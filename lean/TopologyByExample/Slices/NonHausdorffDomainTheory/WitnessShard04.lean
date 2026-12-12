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
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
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
private noncomputable abbrev sp43 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp44 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp45 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp46 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp47 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp48 := (TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp49 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp50 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp52 := (TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp53 := (TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp54 := (TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp55 := (TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp56 := TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)
private noncomputable abbrev sp57 := (TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp58 := TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp59 := (TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp61 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp62 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp63 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp64 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp65 := TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp67 := (TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := (TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(T1Space (sp18)) :=
  propLogic71 _ _ _ Shared00.fact867 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic71 _ _ _ Shared00.fact863 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(T2Space (sp18)) :=
  propLogic70 _ _ _ Shared00.fact281 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(CompactSpace (sp18)) :=
  propLogic70 _ _ _ Shared01.fact998 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic70 _ _ _ Shared00.fact283 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : TopologyByExample.TDSpace (sp45) :=
  propLogic62 _ _ _ Shared01.fact813 Shared01.fact1029 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact6 : T1Space (sp45) :=
  propLogic62 _ _ _ Shared03.fact772 Shared01.fact984 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact7 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic17 _ _ _ Shared01.fact1252 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact8 : ¬(T2Space (sp45)) :=
  propLogic25 _ _ _ Shared00.fact281 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact9 : TopologyByExample.DSpace (sp45) :=
  propLogic62 _ _ _ Shared01.fact1017 Shared01.fact1016 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact10 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic62 _ _ _ Shared01.fact1255 Shared01.fact1011 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact11 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic25 _ _ _ Shared01.fact1034 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact12 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic25 _ _ _ Shared01.fact987 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact13 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic25 _ _ _ Shared01.fact1030 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact14 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic25 _ _ _ Shared01.fact991 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact15 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic25 _ _ _ Shared01.fact990 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact16 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic25 _ _ _ Shared01.fact1012 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact17 : ¬(CompactSpace (sp45)) :=
  propLogic25 _ _ _ Shared01.fact998 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact18 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic25 _ _ _ Shared01.fact989 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact19 : ¬(PrespectralSpace (sp45)) :=
  propLogic25 _ _ _ Shared01.fact1007 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact20 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic17 _ _ _ Shared03.fact751 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact21 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic25 _ _ _ Shared01.fact1027 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic25 _ _ _ Shared00.fact283 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact23 : ¬(Finite (sp45)) :=
  propLogic25 _ _ _ Shared01.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact24 : ¬(Countable (sp45)) :=
  propLogic17 _ _ _ Shared01.fact827 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact25 : ¬(FirstCountableTopology (sp45)) :=
  propLogic25 _ _ _ Shared01.fact1024 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact26 : ¬(SecondCountableTopology (sp45)) :=
  propLogic25 _ _ _ Shared01.fact1032 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact27 : ¬(BaireSpace (sp45)) :=
  propLogic25 _ _ _ Shared01.fact1002 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact28 : T0Space (sp45) :=
  propLogic62 _ _ _ Shared03.fact773 Shared01.fact1038 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact29 : TopologyByExample.TDSpace (sp23) :=
  propLogic6 _ _ fact5 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition30 : Nonempty TopologyByExample.Telophase := by
  have h63 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition31 : Nonempty (sp45) := by
  have h64 : Nonempty TopologyByExample.Telophase := condition30
  let : Nonempty TopologyByExample.Telophase := h64
  have h62 : Nonempty (sp45) := inferInstance
  exact h62
private theorem fact32 : ¬(T1Space (sp23)) :=
  have _h65 : Nonempty (sp45) := condition31
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact33 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h68 : Nonempty (sp45) := condition31
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact34 : ¬(T2Space (sp23)) :=
  have _h71 : Nonempty (sp45) := condition31
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact35 : TopologyByExample.DSpace (sp23) :=
  propLogic6 _ _ fact9 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact36 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic6 _ _ fact10 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact37 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic20 _ _ fact11 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact38 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic20 _ _ fact12 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact39 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic20 _ _ fact13 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact40 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic20 _ _ fact14 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact41 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic20 _ _ fact15 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact42 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic20 _ _ fact16 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact43 : CompactSpace (sp23) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact44 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic20 _ _ fact18 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact45 : ¬(PrespectralSpace (sp23)) :=
  propLogic20 _ _ fact19 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact46 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic20 _ _ fact20 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact47 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic20 _ _ fact21 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact48 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h100 : Nonempty (sp45) := condition31
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact49 : ¬(Finite (sp23)) :=
  propLogic20 _ _ fact23 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact50 : ¬(Countable (sp23)) :=
  propLogic20 _ _ fact24 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact51 : ¬(FirstCountableTopology (sp23)) :=
  propLogic20 _ _ fact25 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact52 : ¬(SecondCountableTopology (sp23)) :=
  propLogic20 _ _ fact26 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact53 : ¬(BaireSpace (sp23)) :=
  propLogic20 _ _ fact27 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact54 : T0Space (sp23) :=
  propLogic6 _ _ fact28 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact55 : TopologyByExample.TDSpace (sp37) :=
  propLogic62 _ _ _ Shared03.fact807 Shared01.fact1029 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact56 : T1Space (sp37) :=
  propLogic62 _ _ _ Shared03.fact797 Shared01.fact984 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact57 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic17 _ _ _ Shared03.fact802 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact58 : ¬(T2Space (sp37)) :=
  propLogic25 _ _ _ Shared00.fact281 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact59 : TopologyByExample.DSpace (sp37) :=
  propLogic62 _ _ _ Shared03.fact798 Shared01.fact1016 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact60 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic62 _ _ _ Shared02.fact1197 Shared01.fact1011 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact61 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic25 _ _ _ Shared01.fact1034 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact62 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic25 _ _ _ Shared01.fact987 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact63 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic25 _ _ _ Shared01.fact1030 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact64 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic25 _ _ _ Shared01.fact991 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact65 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic25 _ _ _ Shared01.fact990 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact66 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic25 _ _ _ Shared01.fact1012 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact67 : ¬(CompactSpace (sp37)) :=
  propLogic25 _ _ _ Shared01.fact998 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact68 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic25 _ _ _ Shared01.fact989 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact69 : ¬(PrespectralSpace (sp37)) :=
  propLogic25 _ _ _ Shared01.fact1007 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact70 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic17 _ _ _ Shared03.fact791 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact71 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic25 _ _ _ Shared01.fact1027 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact72 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic25 _ _ _ Shared00.fact283 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact73 : ¬(Finite (sp37)) :=
  propLogic25 _ _ _ Shared01.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact74 : Countable (sp37) :=
  propLogic62 _ _ _ Shared03.fact795 Shared01.fact994 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact75 : ¬(FirstCountableTopology (sp37)) :=
  propLogic25 _ _ _ Shared01.fact1024 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact76 : ¬(SecondCountableTopology (sp37)) :=
  propLogic25 _ _ _ Shared01.fact1032 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact77 : ¬(BaireSpace (sp37)) :=
  propLogic25 _ _ _ Shared01.fact1002 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact78 : T0Space (sp37) :=
  propLogic62 _ _ _ Shared03.fact810 Shared01.fact1038 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact79 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic18 _ _ _ Shared02.fact786 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact80 : ¬(T1Space (sp28)) :=
  propLogic18 _ _ _ Shared02.fact789 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact81 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic18 _ _ _ Shared02.fact779 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact82 : ¬(T2Space (sp28)) :=
  propLogic18 _ _ _ Shared02.fact790 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact83 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic18 _ _ _ Shared02.fact775 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact84 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic18 _ _ _ Shared02.fact791 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact85 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic18 _ _ _ Shared02.fact784 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact86 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
private theorem fact87 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact86 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact88 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
private theorem fact89 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact88 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact90 : ¬(TopologyByExample.PSpace TopologyByExample.HalfDisc) :=
  propLogic61 _ _ _ fact87 fact89 (fun _ _ ↦ «conditional_rule.p-space-connected-strongly-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact91 : ¬(AlexandrovDiscrete TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact90 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact92 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic23 _ _ _ fact91 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact93 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
private theorem fact94 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact93 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
private theorem fact95 : T25Space TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
private theorem fact96 : T2Space TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact95 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact97 : T1Space TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact96 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact98 : TopologyByExample.TDSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact97 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact99 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ _ fact98 fact91 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact100 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic23 _ _ _ fact99 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact101 : TopologyByExample.KCSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact96 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.HalfDisc)))
private theorem fact102 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
private theorem fact103 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
private theorem fact104 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact105 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact106 : ¬(PrespectralSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ _ fact101 fact105 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact107 : ¬(TopologyByExample.BSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact108 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic23 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact109 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic45 _ _ _ fact96 fact103 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact110 : ¬(LocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact109 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact111 : ¬(TopologyByExample.CSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact112 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic23 _ _ _ fact111 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact113 : TopologyByExample.SoberSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact96 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact114 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc) :=
  propLogic30 _ _ _ fact113 fact110 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact115 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic23 _ _ _ fact114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact116 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact117 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact118 : ¬(CompactSpace (sp28)) :=
  propLogic23 _ _ _ fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact119 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic23 _ _ _ fact110 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact120 : ¬(PrespectralSpace (sp28)) :=
  propLogic23 _ _ _ fact106 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact121 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic18 _ _ _ Shared02.fact769 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact123 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic23 _ _ _ fact122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact124 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic23 _ _ _ fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact125 : ¬(Finite TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact126 : ¬(Finite (sp28)) :=
  propLogic23 _ _ _ fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact127 : Cardinal.mk TopologyByExample.HalfDisc = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.halfDisc
private theorem fact128 : ¬(Cardinal.mk TopologyByExample.HalfDisc < Cardinal.continuum) :=
  propLogic31 _ _ fact127 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact129 : ¬(Countable TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)))
private theorem fact130 : ¬(Countable (sp28)) :=
  propLogic23 _ _ _ fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact131 : FirstCountableTopology TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.firstCountableTopology
private theorem fact132 : FirstCountableTopology (sp28) :=
  propLogic24 _ _ _ fact131 Shared02.fact778 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact133 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
private theorem fact134 : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic31 _ _ fact133 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact135 : ¬(LindelofSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.HalfDisc)))
private theorem fact136 : ¬(SecondCountableTopology TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HalfDisc)))
private theorem fact137 : ¬(SecondCountableTopology (sp28)) :=
  propLogic23 _ _ _ fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact138 : ¬(BaireSpace (sp28)) :=
  propLogic18 _ _ _ Shared02.fact768 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact139 : T0Space TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact97 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact140 : T0Space (sp28) :=
  propLogic24 _ _ _ fact139 Shared02.fact787 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact141 : TopologyByExample.TDSpace (sp42) :=
  propLogic24 _ _ _ fact98 Shared01.fact840 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact142 : ¬(T1Space (sp42)) :=
  propLogic18 _ _ _ Shared01.fact843 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact143 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic18 _ _ _ Shared01.fact835 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact144 : ¬(T2Space (sp42)) :=
  propLogic18 _ _ _ Shared01.fact845 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact145 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic18 _ _ _ Shared01.fact829 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact146 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic18 _ _ _ Shared01.fact846 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact147 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic18 _ _ _ Shared01.fact839 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact148 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic23 _ _ _ fact91 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact149 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic23 _ _ _ fact99 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact150 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic23 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact151 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic23 _ _ _ fact111 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact152 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic23 _ _ _ fact114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact153 : ¬(CompactSpace (sp42)) :=
  propLogic23 _ _ _ fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact154 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic23 _ _ _ fact110 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact155 : ¬(PrespectralSpace (sp42)) :=
  propLogic23 _ _ _ fact106 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact156 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic18 _ _ _ Shared01.fact817 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact157 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic23 _ _ _ fact122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact158 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic23 _ _ _ fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact159 : ¬(Finite (sp42)) :=
  propLogic23 _ _ _ fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact160 : ¬(Countable (sp42)) :=
  propLogic23 _ _ _ fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact161 : FirstCountableTopology (sp42) :=
  propLogic24 _ _ _ fact131 Shared01.fact832 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact162 : ¬(SecondCountableTopology (sp42)) :=
  propLogic23 _ _ _ fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact163 : ¬(BaireSpace (sp42)) :=
  propLogic18 _ _ _ Shared01.fact811 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact164 : T0Space (sp42) :=
  propLogic24 _ _ _ fact139 Shared01.fact842 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact165 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic18 _ _ _ Shared02.fact1123 («conditional_rule.sum-t-d» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact166 : ¬(T1Space (sp12)) :=
  propLogic18 _ _ _ Shared00.fact617 («conditional_rule.sum-t1» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact167 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic18 _ _ _ Shared00.fact607 («conditional_rule.sum-kc-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact168 : ¬(T2Space (sp12)) :=
  propLogic18 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact169 : TopologyByExample.DSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact97 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact170 : TopologyByExample.DSpace (sp57) :=
  propLogic10 _ _ _ fact169 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact171 : TopologyByExample.DSpace (sp12) :=
  propLogic24 _ _ _ fact170 Shared02.fact1098 («conditional_rule.sum-d-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact172 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic18 _ _ _ Shared02.fact1130 («conditional_rule.sum-well-filtered» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact173 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic18 _ _ _ Shared02.fact1121 («conditional_rule.sum-sober» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact174 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic18 _ _ _ Shared02.fact1050 («conditional_rule.sum-alexandrov» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact175 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic18 _ _ _ Shared02.fact1116 («conditional_rule.sum-scott» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact176 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic18 _ _ _ Shared02.fact1052 («conditional_rule.sum-b-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact177 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic18 _ _ _ Shared02.fact1054 («conditional_rule.sum-c-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition178 : Nonempty TopologyByExample.HalfDisc := by
  have h348 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition179 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h350 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h350
private theorem fact180 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  have _h349 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h351 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic23 _ _ _ fact114 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact181 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic23 _ _ _ fact180 («conditional_rule.sum-core-compact» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact182 : ¬(CompactSpace (sp57)) :=
  have _h356 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h357 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic23 _ _ _ fact117 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact183 : ¬(CompactSpace (sp12)) :=
  propLogic23 _ _ _ fact182 («conditional_rule.sum-compact» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact184 : ¬(LocallyCompactSpace (sp57)) :=
  have _h362 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h363 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic99 _ _ _ fact110 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact185 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic23 _ _ _ fact184 («conditional_rule.sum-locally-compact» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact186 : ¬(PrespectralSpace (sp57)) :=
  have _h368 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h369 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic23 _ _ _ fact106 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact187 : ¬(PrespectralSpace (sp12)) :=
  propLogic23 _ _ _ fact186 («conditional_rule.sum-compact-open-basis» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact188 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  have _h374 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h375 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic69 _ _ _ _ _ Shared03.fact359 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact189 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic23 _ _ _ fact188 («conditional_rule.sum-coherent» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact190 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  have _h380 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h381 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact380 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact191 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic23 _ _ _ fact190 («conditional_rule.sum-noetherian» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact192 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic18 _ _ _ Shared00.fact623 («conditional_rule.sum-zero-dimensional» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact193 : ¬(Finite (sp12)) :=
  propLogic18 _ _ _ Shared02.fact1100 («conditional_rule.sum-finite» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact194 : ¬(Countable (sp57)) :=
  have _h390 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h391 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact362 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact195 : ¬(Countable (sp12)) :=
  propLogic23 _ _ _ fact194 («conditional_rule.sum-countable» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact196 : FirstCountableTopology (sp57) :=
  propLogic10 _ _ _ fact131 Shared03.fact375 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact197 : FirstCountableTopology (sp12) :=
  propLogic24 _ _ _ fact196 Shared02.fact1106 («conditional_rule.sum-first-countable» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact198 : ¬(SecondCountableTopology (sp57)) :=
  have _h400 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic26 _ _ fact136 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact199 : ¬(SecondCountableTopology (sp12)) :=
  propLogic23 _ _ _ fact198 («conditional_rule.sum-second-countable» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact200 : ¬(BaireSpace (sp12)) :=
  propLogic18 _ _ _ Shared00.fact585 («conditional_rule.sum-baire» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact201 : T0Space (sp57) :=
  propLogic10 _ _ _ fact139 Shared03.fact397 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact202 : T0Space (sp12) :=
  propLogic24 _ _ _ fact201 Shared02.fact1128 («conditional_rule.sum-t0» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact203 : TopologyByExample.TDSpace (sp34) :=
  propLogic72 _ _ _ fact98 Shared03.fact652 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact204 : ¬(T1Space (sp34)) :=
  propLogic71 _ _ _ Shared03.fact655 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact205 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact644 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact206 : ¬(T2Space (sp34)) :=
  propLogic71 _ _ _ Shared03.fact657 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact207 : TopologyByExample.DSpace (sp34) :=
  propLogic72 _ _ _ fact169 Shared03.fact637 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact208 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact658 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact209 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact651 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact210 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic70 _ _ _ fact91 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact211 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic70 _ _ _ fact99 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact212 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic70 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact213 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic70 _ _ _ fact111 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact214 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic70 _ _ _ fact114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact215 : ¬(CompactSpace (sp34)) :=
  propLogic70 _ _ _ fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact216 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic70 _ _ _ fact110 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact217 : ¬(PrespectralSpace (sp34)) :=
  propLogic70 _ _ _ fact106 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact218 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact633 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact219 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic70 _ _ _ fact122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact220 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic70 _ _ _ fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact221 : ¬(Finite (sp34)) :=
  propLogic70 _ _ _ fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact222 : ¬(Countable (sp34)) :=
  propLogic70 _ _ _ fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact223 : FirstCountableTopology (sp34) :=
  propLogic72 _ _ _ fact131 Shared03.fact642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact224 : ¬(SecondCountableTopology (sp34)) :=
  propLogic70 _ _ _ fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact225 : ¬(BaireSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact631 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact226 : T0Space (sp34) :=
  propLogic72 _ _ _ fact139 Shared03.fact653 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact227 : TopologyByExample.TDSpace (sp43) :=
  propLogic72 _ _ _ fact98 Shared03.fact394 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact228 : T1Space (sp43) :=
  propLogic72 _ _ _ fact97 Shared03.fact619 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact229 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic71 _ _ _ Shared03.fact617 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact230 : ¬(T2Space (sp43)) :=
  propLogic71 _ _ _ Shared03.fact621 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact231 : TopologyByExample.DSpace (sp43) :=
  propLogic72 _ _ _ fact169 Shared03.fact367 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact232 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic71 _ _ _ Shared03.fact402 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact233 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic71 _ _ _ Shared03.fact390 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic70 _ _ _ fact91 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact235 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic70 _ _ _ fact99 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact236 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic70 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact237 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic70 _ _ _ fact111 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact238 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic70 _ _ _ fact114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact239 : ¬(CompactSpace (sp43)) :=
  propLogic70 _ _ _ fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact240 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic70 _ _ _ fact110 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact241 : ¬(PrespectralSpace (sp43)) :=
  propLogic70 _ _ _ fact106 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact242 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic71 _ _ _ Shared03.fact360 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact243 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic70 _ _ _ fact122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact244 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic70 _ _ _ fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact245 : ¬(Finite (sp43)) :=
  propLogic70 _ _ _ fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact246 : ¬(Countable (sp43)) :=
  propLogic70 _ _ _ fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact247 : FirstCountableTopology (sp43) :=
  propLogic72 _ _ _ fact131 Shared03.fact376 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact248 : ¬(SecondCountableTopology (sp43)) :=
  propLogic70 _ _ _ fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact249 : ¬(BaireSpace (sp43)) :=
  propLogic71 _ _ _ Shared03.fact355 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact250 : T0Space (sp43) :=
  propLogic72 _ _ _ fact139 Shared03.fact398 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact251 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic20 _ _ fact79 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition252 : Nonempty (sp28) := by
  have h509 : Nonempty TopologyByExample.HalfDisc := condition178
  let : Nonempty TopologyByExample.HalfDisc := h509
  have h508 : Nonempty (sp28) := inferInstance
  exact h508
private theorem fact253 : ¬(T1Space (sp10)) :=
  have _h510 : Nonempty (sp28) := condition252
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact254 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h513 : Nonempty (sp28) := condition252
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact255 : ¬(T2Space (sp10)) :=
  have _h516 : Nonempty (sp28) := condition252
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact256 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic20 _ _ fact83 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact257 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic20 _ _ fact84 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact258 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic20 _ _ fact85 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact259 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic20 _ _ fact92 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact260 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic20 _ _ fact100 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact261 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic20 _ _ fact108 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact262 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic20 _ _ fact112 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact263 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic20 _ _ fact115 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact264 : CompactSpace (sp10) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact265 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic20 _ _ fact119 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact266 : ¬(PrespectralSpace (sp10)) :=
  propLogic20 _ _ fact120 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact267 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic20 _ _ fact121 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact268 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic20 _ _ fact123 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact269 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h545 : Nonempty (sp28) := condition252
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact270 : ¬(Finite (sp10)) :=
  propLogic20 _ _ fact126 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact271 : ¬(Countable (sp10)) :=
  propLogic20 _ _ fact130 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact272 : FirstCountableTopology (sp10) :=
  propLogic6 _ _ fact132 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact273 : ¬(SecondCountableTopology (sp10)) :=
  propLogic20 _ _ fact137 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact274 : ¬(BaireSpace (sp10)) :=
  propLogic20 _ _ fact138 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact275 : T0Space (sp10) :=
  propLogic6 _ _ fact140 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact276 : TopologyByExample.TDSpace (sp19) :=
  propLogic6 _ _ fact141 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition277 : Nonempty (sp42) := by
  have h563 : Nonempty TopologyByExample.HalfDisc := condition178
  let : Nonempty TopologyByExample.HalfDisc := h563
  have h562 : Nonempty (sp42) := inferInstance
  exact h562
private theorem fact278 : ¬(T1Space (sp19)) :=
  have _h564 : Nonempty (sp42) := condition277
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact279 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h567 : Nonempty (sp42) := condition277
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact280 : ¬(T2Space (sp19)) :=
  have _h570 : Nonempty (sp42) := condition277
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact281 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic20 _ _ fact145 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact282 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic20 _ _ fact146 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact283 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic20 _ _ fact147 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact284 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic20 _ _ fact148 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact285 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic20 _ _ fact149 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact286 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic20 _ _ fact150 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact287 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic20 _ _ fact151 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact288 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic20 _ _ fact152 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact289 : CompactSpace (sp19) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact290 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic20 _ _ fact154 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact291 : ¬(PrespectralSpace (sp19)) :=
  propLogic20 _ _ fact155 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact292 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic20 _ _ fact156 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact293 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic20 _ _ fact157 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact294 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h599 : Nonempty (sp42) := condition277
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact295 : ¬(Finite (sp19)) :=
  propLogic20 _ _ fact159 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact296 : ¬(Countable (sp19)) :=
  propLogic20 _ _ fact160 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact297 : FirstCountableTopology (sp19) :=
  propLogic6 _ _ fact161 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact298 : ¬(SecondCountableTopology (sp19)) :=
  propLogic20 _ _ fact162 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact299 : ¬(BaireSpace (sp19)) :=
  propLogic20 _ _ fact163 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact300 : T0Space (sp19) :=
  propLogic6 _ _ fact164 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact301 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic20 _ _ fact165 («conditional_rule.open-extension-t-d» (X := (sp12)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition302 : Nonempty (sp57) := by
  have h618 : Nonempty TopologyByExample.HalfDisc := condition178
  let : Nonempty TopologyByExample.HalfDisc := h618
  have h619 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h619
  have h617 : Nonempty (sp57) := inferInstance
  exact h617
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition303 : Nonempty (sp12) := by
  have h620 : Nonempty (sp57) := condition302
  let : Nonempty (sp57) := h620
  have h616 : Nonempty (sp12) := inferInstance
  exact h616
private theorem fact304 : ¬(T1Space (sp5)) :=
  have _h621 : Nonempty (sp12) := condition303
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp12)))
private theorem fact305 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h624 : Nonempty (sp12) := condition303
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp12)))
private theorem fact306 : ¬(T2Space (sp5)) :=
  have _h627 : Nonempty (sp12) := condition303
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp12)))
private theorem fact307 : TopologyByExample.DSpace (sp5) :=
  propLogic6 _ _ fact171 («conditional_rule.open-extension-d-space» (X := (sp12)))
private theorem fact308 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic20 _ _ fact172 («conditional_rule.open-extension-well-filtered» (X := (sp12)))
private theorem fact309 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic20 _ _ fact173 («conditional_rule.open-extension-sober» (X := (sp12)))
private theorem fact310 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic20 _ _ fact174 («conditional_rule.open-extension-alexandrov» (X := (sp12)))
private theorem fact311 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic20 _ _ fact175 («conditional_rule.open-extension-scott» (X := (sp12)))
private theorem fact312 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic20 _ _ fact176 («conditional_rule.open-extension-b-space» (X := (sp12)))
private theorem fact313 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic20 _ _ fact177 («conditional_rule.open-extension-c-space» (X := (sp12)))
private theorem fact314 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic20 _ _ fact181 («conditional_rule.open-extension-core-compact» (X := (sp12)))
private theorem fact315 : CompactSpace (sp5) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp12)))
private theorem fact316 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic20 _ _ fact185 («conditional_rule.open-extension-locally-compact» (X := (sp12)))
private theorem fact317 : ¬(PrespectralSpace (sp5)) :=
  propLogic20 _ _ fact187 («conditional_rule.open-extension-compact-open-basis» (X := (sp12)))
private theorem fact318 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic20 _ _ fact189 («conditional_rule.open-extension-coherent» (X := (sp12)))
private theorem fact319 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic20 _ _ fact191 («conditional_rule.open-extension-noetherian» (X := (sp12)))
private theorem fact320 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h656 : Nonempty (sp12) := condition303
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp12)))
private theorem fact321 : ¬(Finite (sp5)) :=
  propLogic20 _ _ fact193 («conditional_rule.open-extension-finite» (X := (sp12)))
private theorem fact322 : ¬(Countable (sp5)) :=
  propLogic20 _ _ fact195 («conditional_rule.open-extension-countable» (X := (sp12)))
private theorem fact323 : FirstCountableTopology (sp5) :=
  propLogic6 _ _ fact197 («conditional_rule.open-extension-first-countable» (X := (sp12)))
private theorem fact324 : ¬(SecondCountableTopology (sp5)) :=
  propLogic20 _ _ fact199 («conditional_rule.open-extension-second-countable» (X := (sp12)))
private theorem fact325 : ¬(BaireSpace (sp5)) :=
  propLogic20 _ _ fact200 («conditional_rule.open-extension-baire» (X := (sp12)))
private theorem fact326 : T0Space (sp5) :=
  propLogic6 _ _ fact202 («conditional_rule.open-extension-t0» (X := (sp12)))
private theorem fact327 : TopologyByExample.TDSpace (sp21) :=
  propLogic6 _ _ fact227 («conditional_rule.open-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition328 : Nonempty (sp43) := by
  have h674 : Nonempty TopologyByExample.HalfDisc := condition178
  let : Nonempty TopologyByExample.HalfDisc := h674
  have h673 : Nonempty (sp43) := inferInstance
  exact h673
private theorem fact329 : ¬(T1Space (sp21)) :=
  have _h675 : Nonempty (sp43) := condition328
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact330 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h678 : Nonempty (sp43) := condition328
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact331 : ¬(T2Space (sp21)) :=
  have _h681 : Nonempty (sp43) := condition328
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact332 : TopologyByExample.DSpace (sp21) :=
  propLogic6 _ _ fact231 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact333 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic20 _ _ fact232 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact334 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic20 _ _ fact233 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact335 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic20 _ _ fact234 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact336 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic20 _ _ fact235 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact337 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic20 _ _ fact236 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact338 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic20 _ _ fact237 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact339 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic20 _ _ fact238 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact340 : CompactSpace (sp21) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact341 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic20 _ _ fact240 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact342 : ¬(PrespectralSpace (sp21)) :=
  propLogic20 _ _ fact241 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact343 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic20 _ _ fact242 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact344 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic20 _ _ fact243 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact345 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h710 : Nonempty (sp43) := condition328
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact346 : ¬(Finite (sp21)) :=
  propLogic20 _ _ fact245 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact347 : ¬(Countable (sp21)) :=
  propLogic20 _ _ fact246 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact348 : FirstCountableTopology (sp21) :=
  propLogic6 _ _ fact247 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact349 : ¬(SecondCountableTopology (sp21)) :=
  propLogic20 _ _ fact248 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact350 : ¬(BaireSpace (sp21)) :=
  propLogic20 _ _ fact249 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact351 : T0Space (sp21) :=
  propLogic6 _ _ fact250 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact352 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic18 _ _ _ Shared02.fact1123 («conditional_rule.sum-t-d» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact353 : ¬(T1Space (sp11)) :=
  propLogic18 _ _ _ Shared00.fact617 («conditional_rule.sum-t1» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact354 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic18 _ _ _ Shared00.fact607 («conditional_rule.sum-kc-space» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact355 : ¬(T2Space (sp11)) :=
  propLogic18 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact356 : T2Space TopologyByExample.Helly.Space := inferInstance
private theorem fact357 : T1Space TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact356 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
private theorem fact358 : TopologyByExample.DSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact357 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Helly.Space)))
private theorem fact359 : TopologyByExample.DSpace (sp55) :=
  propLogic10 _ _ _ fact358 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact360 : TopologyByExample.DSpace (sp11) :=
  propLogic24 _ _ _ fact359 Shared02.fact1098 («conditional_rule.sum-d-space» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact361 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic18 _ _ _ Shared02.fact1130 («conditional_rule.sum-well-filtered» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact362 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic18 _ _ _ Shared02.fact1121 («conditional_rule.sum-sober» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact363 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic18 _ _ _ Shared02.fact1050 («conditional_rule.sum-alexandrov» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact364 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic18 _ _ _ Shared02.fact1116 («conditional_rule.sum-scott» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact365 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic18 _ _ _ Shared02.fact1052 («conditional_rule.sum-b-space» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact366 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic18 _ _ _ Shared02.fact1054 («conditional_rule.sum-c-space» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact367 : CompactSpace TopologyByExample.Helly.Space := inferInstance
private theorem fact368 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact367 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact369 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic9 _ _ _ fact356 fact368 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
private theorem fact370 : LocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic9 _ _ _ fact369 fact368 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact371 : TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact370 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact372 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic10 _ _ _ fact371 Shared03.fact512 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact373 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic24 _ _ _ fact372 Shared02.fact1088 («conditional_rule.sum-core-compact» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact374 : CompactSpace (sp55) :=
  propLogic10 _ _ _ fact367 Shared03.fact506 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact375 : CompactSpace (sp11) :=
  propLogic24 _ _ _ fact374 Shared00.fact591 («conditional_rule.sum-compact» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact376 : LocallyCompactSpace (sp55) :=
  propLogic10 _ _ _ fact370 Shared03.fact496 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact377 : LocallyCompactSpace (sp11) :=
  propLogic24 _ _ _ fact376 Shared02.fact1109 («conditional_rule.sum-locally-compact» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact378 : TopologyByExample.KCSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact356 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Helly.Space)))
private theorem fact379 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
private theorem fact380 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact379 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
private theorem fact381 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact380 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
private theorem fact382 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
private theorem fact383 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact382 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
private theorem fact384 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic32 _ _ _ fact381 fact383 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
private theorem fact385 : ¬(PrespectralSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ _ fact378 fact384 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition386 : Nonempty TopologyByExample.Helly.Space := by
  have h786 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h786
private theorem fact387 : ¬(PrespectralSpace (sp55)) :=
  have _h787 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h788 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic23 _ _ _ fact385 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact388 : ¬(PrespectralSpace (sp11)) :=
  propLogic23 _ _ _ fact387 («conditional_rule.sum-compact-open-basis» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact389 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h793 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h794 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic69 _ _ _ _ _ Shared03.fact359 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact390 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic23 _ _ _ fact389 («conditional_rule.sum-coherent» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact391 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h799 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h800 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact380 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact392 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic23 _ _ _ fact391 («conditional_rule.sum-noetherian» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact393 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic18 _ _ _ Shared00.fact623 («conditional_rule.sum-zero-dimensional» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact394 : ¬(Finite (sp11)) :=
  propLogic18 _ _ _ Shared02.fact1100 («conditional_rule.sum-finite» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact395 : ¬(Countable (sp55)) :=
  have _h809 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h810 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact362 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact396 : ¬(Countable (sp11)) :=
  propLogic23 _ _ _ fact395 («conditional_rule.sum-countable» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact397 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
private theorem fact398 : FirstCountableTopology (sp55) :=
  propLogic10 _ _ _ fact397 Shared03.fact375 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact399 : FirstCountableTopology (sp11) :=
  propLogic24 _ _ _ fact398 Shared02.fact1106 («conditional_rule.sum-first-countable» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact400 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
private theorem fact401 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact400 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
private theorem fact402 : ¬(SecondCountableTopology (sp55)) :=
  have _h821 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic26 _ _ fact401 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact403 : ¬(SecondCountableTopology (sp11)) :=
  propLogic23 _ _ _ fact402 («conditional_rule.sum-second-countable» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact404 : ¬(BaireSpace (sp11)) :=
  propLogic18 _ _ _ Shared00.fact585 («conditional_rule.sum-baire» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact405 : T0Space TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact357 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
private theorem fact406 : T0Space (sp55) :=
  propLogic10 _ _ _ fact405 Shared03.fact397 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact407 : T0Space (sp11) :=
  propLogic24 _ _ _ fact406 Shared02.fact1128 («conditional_rule.sum-t0» (X := (sp55)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact408 : TopologyByExample.TDSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact357 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Helly.Space)))
private theorem fact409 : TopologyByExample.TDSpace (sp32) :=
  propLogic72 _ _ _ fact408 Shared03.fact652 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact410 : ¬(T1Space (sp32)) :=
  propLogic71 _ _ _ Shared03.fact655 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact411 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic71 _ _ _ Shared03.fact644 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact412 : ¬(T2Space (sp32)) :=
  propLogic71 _ _ _ Shared03.fact657 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact413 : TopologyByExample.DSpace (sp32) :=
  propLogic72 _ _ _ fact358 Shared03.fact637 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact414 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic71 _ _ _ Shared03.fact658 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact415 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic71 _ _ _ Shared03.fact651 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact416 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
private theorem fact417 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic5 _ _ fact416 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
private theorem fact418 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact400 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
private theorem fact419 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic45 _ _ _ fact417 fact418 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
private theorem fact420 : ¬(AlexandrovDiscrete TopologyByExample.Helly.Space) :=
  propLogic12 _ _ _ fact357 fact419 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Helly.Space)))
private theorem fact421 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic70 _ _ _ fact420 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact422 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space) :=
  propLogic7 _ _ _ fact408 fact420 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
private theorem fact423 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic70 _ _ _ fact422 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact424 : ¬(TopologyByExample.CSpace TopologyByExample.Helly.Space) :=
  propLogic7 _ _ _ fact408 fact420 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
private theorem fact425 : ¬(TopologyByExample.BSpace TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact424 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Helly.Space)))
private theorem fact426 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic70 _ _ _ fact425 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact427 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic70 _ _ _ fact424 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact428 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic72 _ _ _ fact371 Shared03.fact635 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact429 : CompactSpace (sp32) :=
  propLogic72 _ _ _ fact367 Shared03.fact634 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact430 : LocallyCompactSpace (sp32) :=
  propLogic72 _ _ _ fact370 Shared03.fact645 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact431 : ¬(PrespectralSpace (sp32)) :=
  propLogic70 _ _ _ fact385 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact432 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic71 _ _ _ Shared03.fact633 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact433 : TopologyByExample.SoberSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact356 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Helly.Space)))
private theorem fact434 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space) :=
  propLogic102 _ _ _ _ fact433 fact397 fact418 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)))
private theorem fact435 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic70 _ _ _ fact434 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact436 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic70 _ _ _ fact384 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact437 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact401 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
private theorem fact438 : ¬(Finite (sp32)) :=
  propLogic70 _ _ _ fact437 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact439 : ¬(Countable (sp32)) :=
  propLogic70 _ _ _ fact418 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact440 : FirstCountableTopology (sp32) :=
  propLogic72 _ _ _ fact397 Shared03.fact642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact441 : ¬(SecondCountableTopology (sp32)) :=
  propLogic70 _ _ _ fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact442 : ¬(BaireSpace (sp32)) :=
  propLogic71 _ _ _ Shared03.fact631 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact443 : T0Space (sp32) :=
  propLogic72 _ _ _ fact405 Shared03.fact653 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact444 : TopologyByExample.TDSpace (sp40) :=
  propLogic72 _ _ _ fact408 Shared03.fact394 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact445 : T1Space (sp40) :=
  propLogic72 _ _ _ fact357 Shared03.fact619 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact446 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic71 _ _ _ Shared03.fact617 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact447 : ¬(T2Space (sp40)) :=
  propLogic71 _ _ _ Shared03.fact621 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact448 : TopologyByExample.DSpace (sp40) :=
  propLogic72 _ _ _ fact358 Shared03.fact367 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact449 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic71 _ _ _ Shared03.fact402 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact450 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic71 _ _ _ Shared03.fact390 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact451 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic70 _ _ _ fact420 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact452 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic70 _ _ _ fact422 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact453 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic70 _ _ _ fact425 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact454 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic70 _ _ _ fact424 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact455 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic72 _ _ _ fact371 Shared03.fact615 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact456 : CompactSpace (sp40) :=
  propLogic72 _ _ _ fact367 Shared03.fact609 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact457 : LocallyCompactSpace (sp40) :=
  propLogic72 _ _ _ fact370 Shared03.fact618 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact458 : ¬(PrespectralSpace (sp40)) :=
  propLogic70 _ _ _ fact385 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact459 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic71 _ _ _ Shared03.fact360 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact460 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic70 _ _ _ fact434 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact461 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic70 _ _ _ fact384 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact462 : ¬(Finite (sp40)) :=
  propLogic70 _ _ _ fact437 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact463 : ¬(Countable (sp40)) :=
  propLogic70 _ _ _ fact418 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact464 : FirstCountableTopology (sp40) :=
  propLogic72 _ _ _ fact397 Shared03.fact376 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact465 : ¬(SecondCountableTopology (sp40)) :=
  propLogic70 _ _ _ fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact466 : ¬(BaireSpace (sp40)) :=
  propLogic71 _ _ _ Shared03.fact355 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact467 : T0Space (sp40) :=
  propLogic72 _ _ _ fact405 Shared03.fact398 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact468 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic25 _ _ _ Shared03.fact1168 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact469 : ¬(T1Space (sp63)) :=
  propLogic25 _ _ _ Shared02.fact788 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact470 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic25 _ _ _ Shared01.fact906 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact471 : ¬(T2Space (sp63)) :=
  propLogic25 _ _ _ Shared01.fact912 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact472 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic25 _ _ _ Shared03.fact1155 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact473 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic25 _ _ _ Shared03.fact1165 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact474 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic25 _ _ _ Shared03.fact1166 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact475 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic17 _ _ _ fact91 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact476 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic17 _ _ _ fact99 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact477 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic17 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact478 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic17 _ _ _ fact111 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact479 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic17 _ _ _ fact114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact480 : ¬(CompactSpace (sp63)) :=
  propLogic17 _ _ _ fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact481 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic17 _ _ _ fact110 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact482 : ¬(PrespectralSpace (sp63)) :=
  propLogic17 _ _ _ fact106 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact483 : TopologyByExample.CoherentSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact101 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact484 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic62 _ _ _ fact483 Shared03.fact1141 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact485 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic17 _ _ _ fact122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact486 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic17 _ _ _ fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact487 : ¬(Finite (sp63)) :=
  propLogic17 _ _ _ fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact488 : ¬(Countable (sp63)) :=
  propLogic17 _ _ _ fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact489 : FirstCountableTopology (sp63) :=
  propLogic62 _ _ _ fact131 Shared03.fact1157 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact490 : ¬(SecondCountableTopology (sp63)) :=
  propLogic17 _ _ _ fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact491 : ¬(BaireSpace (sp63)) :=
  propLogic25 _ _ _ Shared03.fact1137 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact492 : T0Space (sp63) :=
  propLogic62 _ _ _ fact139 Shared03.fact1129 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact493 : TopologyByExample.TDSpace (sp64) :=
  propLogic62 _ _ _ fact98 Shared03.fact686 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact494 : ¬(T1Space (sp64)) :=
  propLogic25 _ _ _ Shared03.fact689 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact495 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic25 _ _ _ Shared03.fact1093 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact496 : ¬(T2Space (sp64)) :=
  propLogic25 _ _ _ Shared03.fact1102 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact497 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic25 _ _ _ Shared03.fact155 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact498 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic25 _ _ _ Shared03.fact941 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact499 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic25 _ _ _ Shared03.fact942 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact500 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic17 _ _ _ fact91 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact501 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic17 _ _ _ fact99 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact502 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic17 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact503 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic17 _ _ _ fact111 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact504 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic17 _ _ _ fact114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact505 : ¬(CompactSpace (sp64)) :=
  propLogic17 _ _ _ fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact506 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic17 _ _ _ fact110 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact507 : ¬(PrespectralSpace (sp64)) :=
  propLogic17 _ _ _ fact106 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact508 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic62 _ _ _ fact483 Shared02.fact324 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact509 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic17 _ _ _ fact122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact510 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic17 _ _ _ fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact511 : ¬(Finite (sp64)) :=
  propLogic17 _ _ _ fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact512 : ¬(Countable (sp64)) :=
  propLogic17 _ _ _ fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact513 : FirstCountableTopology (sp64) :=
  propLogic62 _ _ _ fact131 Shared03.fact932 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact514 : ¬(SecondCountableTopology (sp64)) :=
  propLogic17 _ _ _ fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact515 : ¬(BaireSpace (sp64)) :=
  propLogic25 _ _ _ Shared03.fact664 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact516 : T0Space (sp64) :=
  propLogic62 _ _ _ fact139 Shared03.fact198 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact517 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic71 _ _ _ Shared02.fact1123 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact518 : ¬(T1Space (sp46)) :=
  propLogic71 _ _ _ Shared00.fact617 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact519 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic71 _ _ _ Shared00.fact607 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact520 : ¬(T2Space (sp46)) :=
  propLogic71 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact521 : TopologyByExample.DSpace (sp46) :=
  propLogic72 _ _ _ fact169 Shared02.fact1098 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact522 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic71 _ _ _ Shared02.fact1130 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact523 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic71 _ _ _ Shared02.fact1121 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact524 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic70 _ _ _ fact91 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact525 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic70 _ _ _ fact99 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact526 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic70 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact527 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic70 _ _ _ fact111 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact528 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic70 _ _ _ fact114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact529 : ¬(CompactSpace (sp46)) :=
  propLogic70 _ _ _ fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact530 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic70 _ _ _ fact110 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact531 : ¬(PrespectralSpace (sp46)) :=
  propLogic70 _ _ _ fact106 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact532 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic72 _ _ _ fact483 Shared02.fact1064 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact533 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic70 _ _ _ fact122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact534 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic70 _ _ _ fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact535 : ¬(Finite (sp46)) :=
  propLogic70 _ _ _ fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : ¬(Countable (sp46)) :=
  propLogic70 _ _ _ fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : FirstCountableTopology (sp46) :=
  propLogic72 _ _ _ fact131 Shared02.fact1106 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : ¬(SecondCountableTopology (sp46)) :=
  propLogic70 _ _ _ fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact539 : ¬(BaireSpace (sp46)) :=
  propLogic71 _ _ _ Shared00.fact585 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact540 : T0Space (sp46) :=
  propLogic72 _ _ _ fact139 Shared02.fact1128 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact541 : TopologyByExample.TDSpace (sp50) :=
  propLogic62 _ _ _ fact98 Shared02.fact511 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact542 : ¬(T1Space (sp50)) :=
  propLogic25 _ _ _ Shared02.fact514 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact543 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic25 _ _ _ Shared02.fact504 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact544 : ¬(T2Space (sp50)) :=
  propLogic25 _ _ _ Shared02.fact515 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact545 : TopologyByExample.DSpace (sp50) :=
  propLogic62 _ _ _ fact169 Shared02.fact496 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact546 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic25 _ _ _ Shared02.fact516 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact547 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic25 _ _ _ Shared02.fact510 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact548 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic17 _ _ _ fact91 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact549 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic17 _ _ _ fact99 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact550 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic17 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact551 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic17 _ _ _ fact111 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact552 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic17 _ _ _ fact114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact553 : ¬(CompactSpace (sp50)) :=
  propLogic17 _ _ _ fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact554 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic17 _ _ _ fact110 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact555 : ¬(PrespectralSpace (sp50)) :=
  propLogic17 _ _ _ fact106 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact556 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic62 _ _ _ fact483 Shared02.fact489 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact557 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic17 _ _ _ fact122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact558 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic17 _ _ _ fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact559 : ¬(Finite (sp50)) :=
  propLogic17 _ _ _ fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact560 : ¬(Countable (sp50)) :=
  propLogic17 _ _ _ fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact561 : FirstCountableTopology (sp50) :=
  propLogic62 _ _ _ fact131 Shared02.fact503 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact562 : ¬(SecondCountableTopology (sp50)) :=
  propLogic17 _ _ _ fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact563 : ¬(BaireSpace (sp50)) :=
  propLogic25 _ _ _ Shared02.fact485 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact564 : T0Space (sp50) :=
  propLogic62 _ _ _ fact139 Shared02.fact513 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact565 : TopologyByExample.TDSpace (sp68) :=
  propLogic24 _ _ _ fact98 Shared03.fact392 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact566 : T1Space (sp68) :=
  propLogic24 _ _ _ fact97 Shared03.fact351 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact567 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic18 _ _ _ Shared03.fact643 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact568 : ¬(T2Space (sp68)) :=
  propLogic18 _ _ _ Shared03.fact656 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact569 : TopologyByExample.DSpace (sp68) :=
  propLogic24 _ _ _ fact169 Shared03.fact365 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact570 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic18 _ _ _ Shared03.fact388 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact571 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic18 _ _ _ Shared03.fact389 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact572 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic18 _ _ _ Shared03.fact626 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact573 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic18 _ _ _ Shared03.fact648 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact574 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic18 _ _ _ Shared03.fact629 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact575 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic18 _ _ _ Shared03.fact628 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact576 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic23 _ _ _ fact114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact577 : ¬(CompactSpace (sp68)) :=
  propLogic23 _ _ _ fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact578 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic23 _ _ _ fact110 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact579 : ¬(PrespectralSpace (sp68)) :=
  propLogic23 _ _ _ fact106 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact580 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic24 _ _ _ fact483 Shared02.fact488 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact581 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic23 _ _ _ fact122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact582 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic18 _ _ _ Shared03.fact660 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact583 : ¬(Finite (sp68)) :=
  propLogic18 _ _ _ Shared03.fact640 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact584 : ¬(Countable (sp68)) :=
  propLogic23 _ _ _ fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact585 : FirstCountableTopology (sp68) :=
  propLogic24 _ _ _ fact131 Shared03.fact373 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact586 : ¬(SecondCountableTopology (sp68)) :=
  propLogic23 _ _ _ fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact587 : ¬(BaireSpace (sp68)) :=
  propLogic18 _ _ _ Shared03.fact354 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact588 : T0Space (sp68) :=
  propLogic24 _ _ _ fact139 Shared03.fact396 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact589 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact770 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact590 : ¬(T1Space (sp61)) :=
  propLogic18 _ _ _ Shared01.fact335 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact591 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic18 _ _ _ Shared01.fact330 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact592 : ¬(T2Space (sp61)) :=
  propLogic18 _ _ _ Shared01.fact336 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact593 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact759 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact594 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact776 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact595 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact768 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact596 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic18 _ _ _ Shared01.fact317 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact597 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic18 _ _ _ Shared01.fact332 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact598 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic18 _ _ _ Shared01.fact320 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact599 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic18 _ _ _ Shared01.fact319 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact600 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic24 _ _ _ Shared01.fact393 Shared03.fact757 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact601 : ¬(CompactSpace (sp61)) :=
  propLogic18 _ _ _ Shared01.fact323 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact602 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact766 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact603 : ¬(PrespectralSpace (sp61)) :=
  propLogic18 _ _ _ Shared01.fact324 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact604 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic24 _ _ _ Shared01.fact388 Shared01.fact322 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact605 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic18 _ _ _ Shared01.fact331 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact606 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic18 _ _ _ Shared01.fact338 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact607 : ¬(Finite (sp61)) :=
  propLogic18 _ _ _ Shared01.fact327 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact608 : ¬(Countable (sp61)) :=
  propLogic18 _ _ _ Shared01.fact316 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact609 : FirstCountableTopology (sp61) :=
  propLogic24 _ _ _ Shared01.fact398 Shared03.fact764 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact610 : ¬(SecondCountableTopology (sp61)) :=
  propLogic23 _ _ _ Shared01.fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact611 : ¬(BaireSpace (sp61)) :=
  propLogic18 _ _ _ Shared01.fact321 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact612 : T0Space (sp61) :=
  propLogic24 _ _ _ Shared01.fact402 Shared03.fact774 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact613 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic20 _ _ fact468 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition614 : Nonempty (sp63) := by
  have h1244 : Nonempty TopologyByExample.HalfDisc := condition178
  let : Nonempty TopologyByExample.HalfDisc := h1244
  have h1243 : Nonempty (sp63) := inferInstance
  exact h1243
private theorem fact615 : ¬(T1Space (sp41)) :=
  have _h1245 : Nonempty (sp63) := condition614
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact616 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h1248 : Nonempty (sp63) := condition614
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact617 : ¬(T2Space (sp41)) :=
  have _h1251 : Nonempty (sp63) := condition614
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact618 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic20 _ _ fact472 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact619 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic20 _ _ fact473 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact620 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic20 _ _ fact474 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact621 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic20 _ _ fact475 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact622 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic20 _ _ fact476 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact623 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic20 _ _ fact477 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact624 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic20 _ _ fact478 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact625 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic20 _ _ fact479 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact626 : CompactSpace (sp41) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact627 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic20 _ _ fact481 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact628 : ¬(PrespectralSpace (sp41)) :=
  propLogic20 _ _ fact482 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact629 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic6 _ _ fact484 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact630 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic20 _ _ fact485 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact631 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h1280 : Nonempty (sp63) := condition614
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact632 : ¬(Finite (sp41)) :=
  propLogic20 _ _ fact487 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact633 : ¬(Countable (sp41)) :=
  propLogic20 _ _ fact488 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact634 : FirstCountableTopology (sp41) :=
  propLogic6 _ _ fact489 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact635 : ¬(SecondCountableTopology (sp41)) :=
  propLogic20 _ _ fact490 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact636 : ¬(BaireSpace (sp41)) :=
  propLogic20 _ _ fact491 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact637 : T0Space (sp41) :=
  propLogic6 _ _ fact492 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact638 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic20 _ _ fact517 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition639 : Nonempty (sp46) := by
  have h1298 : Nonempty TopologyByExample.HalfDisc := condition178
  let : Nonempty TopologyByExample.HalfDisc := h1298
  have h1297 : Nonempty (sp46) := inferInstance
  exact h1297
private theorem fact640 : ¬(T1Space (sp25)) :=
  have _h1299 : Nonempty (sp46) := condition639
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact641 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h1302 : Nonempty (sp46) := condition639
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact642 : ¬(T2Space (sp25)) :=
  have _h1305 : Nonempty (sp46) := condition639
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact643 : TopologyByExample.DSpace (sp25) :=
  propLogic6 _ _ fact521 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact644 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic20 _ _ fact522 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact645 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic20 _ _ fact523 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact646 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic20 _ _ fact524 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact647 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic20 _ _ fact525 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact648 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic20 _ _ fact526 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact649 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic20 _ _ fact527 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact650 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic20 _ _ fact528 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact651 : CompactSpace (sp25) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact652 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic20 _ _ fact530 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact653 : ¬(PrespectralSpace (sp25)) :=
  propLogic20 _ _ fact531 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact654 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic6 _ _ fact532 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact655 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic20 _ _ fact533 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact656 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h1334 : Nonempty (sp46) := condition639
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact657 : ¬(Finite (sp25)) :=
  propLogic20 _ _ fact535 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact658 : ¬(Countable (sp25)) :=
  propLogic20 _ _ fact536 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact659 : FirstCountableTopology (sp25) :=
  propLogic6 _ _ fact537 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact660 : ¬(SecondCountableTopology (sp25)) :=
  propLogic20 _ _ fact538 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact661 : ¬(BaireSpace (sp25)) :=
  propLogic20 _ _ fact539 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact662 : T0Space (sp25) :=
  propLogic6 _ _ fact540 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact663 : TopologyByExample.TDSpace (sp51) :=
  propLogic6 _ _ fact565 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition664 : Nonempty (sp68) := by
  have h1352 : Nonempty TopologyByExample.HalfDisc := condition178
  let : Nonempty TopologyByExample.HalfDisc := h1352
  have h1351 : Nonempty (sp68) := inferInstance
  exact h1351
private theorem fact665 : ¬(T1Space (sp51)) :=
  have _h1353 : Nonempty (sp68) := condition664
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact666 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1356 : Nonempty (sp68) := condition664
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact667 : ¬(T2Space (sp51)) :=
  have _h1359 : Nonempty (sp68) := condition664
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact668 : TopologyByExample.DSpace (sp51) :=
  propLogic6 _ _ fact569 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact669 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic20 _ _ fact570 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact670 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic20 _ _ fact571 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact671 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic20 _ _ fact572 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact672 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic20 _ _ fact573 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact673 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic20 _ _ fact574 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact674 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic20 _ _ fact575 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact675 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic20 _ _ fact576 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact676 : CompactSpace (sp51) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact677 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic20 _ _ fact578 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact678 : ¬(PrespectralSpace (sp51)) :=
  propLogic20 _ _ fact579 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact679 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic6 _ _ fact580 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact680 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic20 _ _ fact581 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact681 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1388 : Nonempty (sp68) := condition664
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact682 : ¬(Finite (sp51)) :=
  propLogic20 _ _ fact583 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact683 : ¬(Countable (sp51)) :=
  propLogic20 _ _ fact584 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact684 : FirstCountableTopology (sp51) :=
  propLogic6 _ _ fact585 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact685 : ¬(SecondCountableTopology (sp51)) :=
  propLogic20 _ _ fact586 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact686 : ¬(BaireSpace (sp51)) :=
  propLogic20 _ _ fact587 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact687 : T0Space (sp51) :=
  propLogic6 _ _ fact588 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact688 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic20 _ _ fact589 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition689 : Nonempty TopologyByExample.LongRay := by
  have h1406 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition690 : Nonempty (sp61) := by
  have h1407 : Nonempty TopologyByExample.LongRay := condition689
  let : Nonempty TopologyByExample.LongRay := h1407
  have h1405 : Nonempty (sp61) := inferInstance
  exact h1405
private theorem fact691 : ¬(T1Space (sp35)) :=
  have _h1408 : Nonempty (sp61) := condition690
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact692 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1411 : Nonempty (sp61) := condition690
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact693 : ¬(T2Space (sp35)) :=
  have _h1414 : Nonempty (sp61) := condition690
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact694 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic20 _ _ fact593 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact695 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic20 _ _ fact594 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact696 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic20 _ _ fact595 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact697 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic20 _ _ fact596 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact698 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic20 _ _ fact597 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact699 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic20 _ _ fact598 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact700 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic20 _ _ fact599 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact701 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic6 _ _ fact600 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact702 : CompactSpace (sp35) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact703 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic20 _ _ fact602 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact704 : ¬(PrespectralSpace (sp35)) :=
  propLogic20 _ _ fact603 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact705 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic6 _ _ fact604 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact706 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic20 _ _ fact605 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact707 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1443 : Nonempty (sp61) := condition690
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact708 : ¬(Finite (sp35)) :=
  propLogic20 _ _ fact607 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact709 : ¬(Countable (sp35)) :=
  propLogic20 _ _ fact608 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact710 : FirstCountableTopology (sp35) :=
  propLogic6 _ _ fact609 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact711 : ¬(SecondCountableTopology (sp35)) :=
  propLogic20 _ _ fact610 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact712 : ¬(BaireSpace (sp35)) :=
  propLogic20 _ _ fact611 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact713 : T0Space (sp35) :=
  propLogic6 _ _ fact612 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact714 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic71 _ _ _ Shared02.fact1123 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact715 : ¬(T1Space (sp44)) :=
  propLogic71 _ _ _ Shared00.fact617 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact716 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic71 _ _ _ Shared00.fact607 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact717 : ¬(T2Space (sp44)) :=
  propLogic71 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact718 : TopologyByExample.DSpace (sp44) :=
  propLogic72 _ _ _ fact358 Shared02.fact1098 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact719 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic71 _ _ _ Shared02.fact1130 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact720 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic71 _ _ _ Shared02.fact1121 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact721 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic70 _ _ _ fact420 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact722 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic70 _ _ _ fact422 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact723 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic70 _ _ _ fact425 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact724 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic70 _ _ _ fact424 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact725 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic72 _ _ _ fact371 Shared02.fact1088 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact726 : CompactSpace (sp44) :=
  propLogic72 _ _ _ fact367 Shared00.fact591 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact727 : LocallyCompactSpace (sp44) :=
  propLogic72 _ _ _ fact370 Shared02.fact1109 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact728 : ¬(PrespectralSpace (sp44)) :=
  propLogic70 _ _ _ fact385 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact729 : TopologyByExample.CoherentSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact378 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Helly.Space)))
private theorem fact730 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic72 _ _ _ fact729 Shared02.fact1064 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact731 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic70 _ _ _ fact434 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact732 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic70 _ _ _ fact384 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact733 : ¬(Finite (sp44)) :=
  propLogic70 _ _ _ fact437 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact734 : ¬(Countable (sp44)) :=
  propLogic70 _ _ _ fact418 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact735 : FirstCountableTopology (sp44) :=
  propLogic72 _ _ _ fact397 Shared02.fact1106 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact736 : ¬(SecondCountableTopology (sp44)) :=
  propLogic70 _ _ _ fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact737 : ¬(BaireSpace (sp44)) :=
  propLogic71 _ _ _ Shared00.fact585 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact738 : T0Space (sp44) :=
  propLogic72 _ _ _ fact405 Shared02.fact1128 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact739 : TopologyByExample.TDSpace (sp67) :=
  propLogic24 _ _ _ fact408 Shared03.fact392 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact740 : T1Space (sp67) :=
  propLogic24 _ _ _ fact357 Shared03.fact351 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact741 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact643 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact742 : ¬(T2Space (sp67)) :=
  propLogic18 _ _ _ Shared03.fact656 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact743 : TopologyByExample.DSpace (sp67) :=
  propLogic24 _ _ _ fact358 Shared03.fact365 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact744 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact388 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact745 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact389 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact746 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic18 _ _ _ Shared03.fact626 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact747 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact648 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact748 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact629 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact749 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact628 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact750 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic24 _ _ _ fact371 Shared03.fact614 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact751 : CompactSpace (sp67) :=
  propLogic24 _ _ _ fact367 Shared03.fact608 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact752 : LocallyCompactSpace (sp67) :=
  propLogic24 _ _ _ fact370 Shared03.fact613 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact753 : ¬(PrespectralSpace (sp67)) :=
  propLogic23 _ _ _ fact385 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact754 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic24 _ _ _ fact729 Shared02.fact488 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact755 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic23 _ _ _ fact434 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact756 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact660 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact757 : ¬(Finite (sp67)) :=
  propLogic18 _ _ _ Shared03.fact640 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact758 : ¬(Countable (sp67)) :=
  propLogic23 _ _ _ fact418 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact759 : FirstCountableTopology (sp67) :=
  propLogic24 _ _ _ fact397 Shared03.fact373 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact760 : ¬(SecondCountableTopology (sp67)) :=
  propLogic23 _ _ _ fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact761 : ¬(BaireSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact354 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact762 : T0Space (sp67) :=
  propLogic24 _ _ _ fact405 Shared03.fact396 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact763 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic20 _ _ Shared03.fact770 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition764 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h1558 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h1558
private theorem fact765 : ¬(T1Space (sp60)) :=
  have _h1559 : Nonempty TopologyByExample.HofmannLawsonSpace := condition764
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact766 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1562 : Nonempty TopologyByExample.HofmannLawsonSpace := condition764
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact767 : ¬(T2Space (sp60)) :=
  have _h1565 : Nonempty TopologyByExample.HofmannLawsonSpace := condition764
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact768 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic20 _ _ Shared03.fact759 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact769 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic20 _ _ Shared03.fact776 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact770 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic20 _ _ Shared03.fact768 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact771 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic20 _ _ Shared01.fact317 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact772 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic20 _ _ Shared01.fact332 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact773 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic20 _ _ Shared01.fact320 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact774 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic20 _ _ Shared01.fact319 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact775 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic6 _ _ Shared03.fact757 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact776 : CompactSpace (sp60) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact777 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic20 _ _ Shared03.fact766 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact778 : ¬(PrespectralSpace (sp60)) :=
  propLogic20 _ _ Shared01.fact324 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact779 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic6 _ _ Shared01.fact322 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact780 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic20 _ _ Shared01.fact331 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact781 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1594 : Nonempty TopologyByExample.HofmannLawsonSpace := condition764
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact782 : ¬(Finite (sp60)) :=
  propLogic20 _ _ Shared01.fact327 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact783 : ¬(Countable (sp60)) :=
  propLogic20 _ _ Shared01.fact316 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact784 : FirstCountableTopology (sp60) :=
  propLogic6 _ _ Shared03.fact764 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact785 : SecondCountableTopology (sp60) :=
  propLogic6 _ _ Shared03.fact763 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact786 : ¬(BaireSpace (sp60)) :=
  propLogic20 _ _ Shared01.fact321 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact787 : T0Space (sp60) :=
  propLogic6 _ _ Shared03.fact774 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact788 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact789 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact788 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact790 : TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact789 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact791 : TopologyByExample.TDSpace (sp48) :=
  propLogic9 _ _ _ fact790 Shared03.fact567 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition792 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h1615 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h1615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition793 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1617 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1617
private theorem fact794 : ¬(T1Space (sp48)) :=
  have _h1616 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  have _h1618 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic25 _ _ _ Shared03.fact654 («conditional_rule.product-t1» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact795 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h1621 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  have _h1622 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic84 _ _ _ Shared01.fact440 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact796 : ¬(T2Space (sp48)) :=
  have _h1625 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  have _h1626 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic25 _ _ _ Shared01.fact447 («conditional_rule.product-t2» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact797 : TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact789 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact798 : TopologyByExample.DSpace (sp48) :=
  propLogic9 _ _ _ fact797 Shared03.fact530 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact799 : TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact788 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact800 : TopologyByExample.SoberSpace (sp48) :=
  propLogic9 _ _ _ fact799 Shared03.fact531 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact801 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic4 _ _ fact800 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact802 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
private theorem fact803 : ¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact802 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact804 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h1641 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  have _h1642 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact803 («conditional_rule.product-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact805 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic7 _ _ _ fact790 fact803 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact806 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h1647 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  have _h1648 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic28 _ _ _ _ _ fact805 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact807 : ¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic7 _ _ _ fact790 fact803 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact808 : ¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact807 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact809 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h1655 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  have _h1656 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact808 («conditional_rule.product-b-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact810 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h1659 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  have _h1660 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact807 («conditional_rule.product-c-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact811 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact812 : TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact811 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact813 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic9 _ _ _ fact812 Shared03.fact137 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact814 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
private theorem fact815 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact814 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact816 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact815 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact817 : ¬(CompactSpace (sp48)) :=
  have _h1671 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  have _h1672 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact816 («conditional_rule.product-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact818 : LocallyCompactSpace (sp48) :=
  propLogic9 _ _ _ fact811 Shared03.fact136 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact819 : TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact788 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact820 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact821 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
private theorem fact822 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact821 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact823 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic32 _ _ _ fact820 fact822 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact824 : ¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ _ fact819 fact823 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact825 : ¬(PrespectralSpace (sp48)) :=
  have _h1685 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  have _h1686 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact824 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact826 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h1689 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  have _h1690 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic63 _ _ _ _ _ Shared03.fact114 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact827 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact816 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact828 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h1695 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  have _h1696 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact827 («conditional_rule.product-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact829 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1699 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  have _h1700 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact823 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact830 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact802 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact831 : ¬(Finite TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact830 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact832 : ¬(Finite (sp48)) :=
  have _h1707 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  have _h1708 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact831 («conditional_rule.product-finite» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact833 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
private theorem fact834 : ¬(Countable TopologyByExample.GillmanJerisonLambda) :=
  propLogic39 _ _ _ fact789 fact833 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact835 : ¬(Countable (sp48)) :=
  have _h1713 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  have _h1714 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact834 («conditional_rule.product-countable» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact836 : ¬(FirstCountableTopology (sp48)) :=
  have _h1717 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic26 _ _ fact802 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact837 : ¬(SecondCountableTopology (sp48)) :=
  have _h1720 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic26 _ _ fact830 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact838 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact811 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact839 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic9 _ _ _ fact788 fact838 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact840 : BaireSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic9 _ _ _ fact839 fact838 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact841 : BaireSpace (sp48) :=
  have _h1729 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  have _h1730 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic51 _ _ _ _ _ _ _ fact840 Shared03.fact136 Shared03.fact532 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact842 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact789 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact843 : T0Space (sp48) :=
  propLogic9 _ _ _ fact842 Shared03.fact196 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact844 : TopologyByExample.TDSpace (sp56) :=
  propLogic42 _ _ fact790 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact845 : ¬(T1Space (sp56)) :=
  have _h1739 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact846 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h1742 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact847 : ¬(T2Space (sp56)) :=
  have _h1745 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact848 : TopologyByExample.DSpace (sp56) :=
  propLogic42 _ _ fact797 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact849 : TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact819 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact850 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic42 _ _ fact849 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact851 : TopologyByExample.SoberSpace (sp56) :=
  propLogic42 _ _ fact799 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact852 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic26 _ _ fact803 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact853 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic97 _ _ _ fact805 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact854 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic41 _ _ fact808 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact855 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic41 _ _ fact807 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact856 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic42 _ _ fact812 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact857 : ¬(CompactSpace (sp56)) :=
  propLogic41 _ _ fact816 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact858 : LocallyCompactSpace (sp56) :=
  propLogic42 _ _ fact811 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact859 : ¬(PrespectralSpace (sp56)) :=
  propLogic41 _ _ fact824 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact860 : TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact819 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact861 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic42 _ _ fact860 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact862 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic41 _ _ fact827 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact863 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h1778 : Nonempty TopologyByExample.GillmanJerisonLambda := condition792
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact864 : ¬(Finite (sp56)) :=
  propLogic41 _ _ fact831 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact865 : ¬(Countable (sp56)) :=
  propLogic41 _ _ fact834 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact866 : ¬(FirstCountableTopology (sp56)) :=
  propLogic41 _ _ fact802 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact867 : ¬(SecondCountableTopology (sp56)) :=
  propLogic41 _ _ fact830 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact868 : BaireSpace (sp56) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact869 : T0Space (sp56) :=
  propLogic42 _ _ fact842 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact870 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic20 _ _ fact79 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact871 : ¬(T1Space (sp9)) :=
  have _h1795 : Nonempty (sp28) := condition252
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp28)))
private theorem fact872 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h1798 : Nonempty (sp28) := condition252
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp28)))
private theorem fact873 : ¬(T2Space (sp9)) :=
  have _h1801 : Nonempty (sp28) := condition252
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp28)))
private theorem fact874 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic20 _ _ fact83 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact875 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic20 _ _ fact84 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact876 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic20 _ _ fact85 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact877 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic19 _ _ fact92 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact878 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic29 _ _ _ fact100 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact879 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic20 _ _ fact108 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact880 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic20 _ _ fact112 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact881 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic20 _ _ fact115 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact882 : ¬(CompactSpace (sp9)) :=
  propLogic20 _ _ fact118 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact883 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic20 _ _ fact119 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact884 : ¬(PrespectralSpace (sp9)) :=
  propLogic20 _ _ fact120 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact885 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic20 _ _ fact121 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact886 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic20 _ _ fact123 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact887 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1830 : Nonempty (sp28) := condition252
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact888 : ¬(Finite (sp9)) :=
  propLogic20 _ _ fact126 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact889 : ¬(Countable (sp9)) :=
  propLogic20 _ _ fact130 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact890 : FirstCountableTopology (sp9) :=
  propLogic6 _ _ fact132 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact891 : ¬(SecondCountableTopology (sp9)) :=
  propLogic20 _ _ fact137 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact892 : BaireSpace (sp9) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact893 : T0Space (sp9) :=
  propLogic6 _ _ fact140 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact894 : TopologyByExample.TDSpace (sp24) :=
  propLogic72 _ _ _ fact98 Shared02.fact593 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact895 : ¬(T1Space (sp24)) :=
  propLogic71 _ _ _ Shared02.fact597 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact896 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic71 _ _ _ Shared02.fact578 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact897 : ¬(T2Space (sp24)) :=
  propLogic71 _ _ _ Shared02.fact599 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact898 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic71 _ _ _ Shared02.fact570 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact899 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic71 _ _ _ Shared02.fact600 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact900 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic71 _ _ _ Shared02.fact590 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact901 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic70 _ _ _ fact91 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact902 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic70 _ _ _ fact99 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact903 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic70 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact904 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic70 _ _ _ fact111 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact905 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic70 _ _ _ fact114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact906 : ¬(CompactSpace (sp24)) :=
  propLogic70 _ _ _ fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact907 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic70 _ _ _ fact110 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact908 : ¬(PrespectralSpace (sp24)) :=
  propLogic70 _ _ _ fact106 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact909 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic71 _ _ _ Shared02.fact555 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact910 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic70 _ _ _ fact122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact911 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic70 _ _ _ fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact912 : ¬(Finite (sp24)) :=
  propLogic70 _ _ _ fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact913 : ¬(Countable (sp24)) :=
  propLogic70 _ _ _ fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact914 : FirstCountableTopology (sp24) :=
  propLogic72 _ _ _ fact131 Shared02.fact576 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact915 : ¬(SecondCountableTopology (sp24)) :=
  propLogic70 _ _ _ fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact916 : BaireSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.baireSpace
private theorem fact917 : BaireSpace (sp24) :=
  propLogic72 _ _ _ fact916 Shared02.fact552 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact918 : T0Space (sp24) :=
  propLogic72 _ _ _ fact139 Shared02.fact595 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact919 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic20 _ _ fact165 («conditional_rule.closed-extension-t-d» (X := (sp12)))
private theorem fact920 : ¬(T1Space (sp3)) :=
  have _h1895 : Nonempty (sp12) := condition303
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp12)))
private theorem fact921 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1898 : Nonempty (sp12) := condition303
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp12)))
private theorem fact922 : ¬(T2Space (sp3)) :=
  have _h1901 : Nonempty (sp12) := condition303
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp12)))
private theorem fact923 : TopologyByExample.DSpace (sp3) :=
  propLogic6 _ _ fact171 («conditional_rule.closed-extension-d-space» (X := (sp12)))
private theorem fact924 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic20 _ _ fact172 («conditional_rule.closed-extension-well-filtered» (X := (sp12)))
private theorem fact925 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic20 _ _ fact173 («conditional_rule.closed-extension-sober» (X := (sp12)))
private theorem fact926 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic19 _ _ fact174 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp12)))
private theorem fact927 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic29 _ _ _ fact175 («conditional_rule.closed-extension-scott» (X := (sp12)))
private theorem fact928 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic20 _ _ fact176 («conditional_rule.closed-extension-b-space» (X := (sp12)))
private theorem fact929 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic20 _ _ fact177 («conditional_rule.closed-extension-c-space» (X := (sp12)))
private theorem fact930 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic20 _ _ fact181 («conditional_rule.closed-extension-core-compact» (X := (sp12)))
private theorem fact931 : ¬(CompactSpace (sp3)) :=
  propLogic20 _ _ fact183 («conditional_rule.closed-extension-compact» (X := (sp12)))
private theorem fact932 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic20 _ _ fact185 («conditional_rule.closed-extension-locally-compact» (X := (sp12)))
private theorem fact933 : ¬(PrespectralSpace (sp3)) :=
  propLogic20 _ _ fact187 («conditional_rule.closed-extension-compact-open-basis» (X := (sp12)))
private theorem fact934 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic20 _ _ fact189 («conditional_rule.closed-extension-coherent» (X := (sp12)))
private theorem fact935 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic20 _ _ fact191 («conditional_rule.closed-extension-noetherian» (X := (sp12)))
private theorem fact936 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1930 : Nonempty (sp12) := condition303
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp12)))
private theorem fact937 : ¬(Finite (sp3)) :=
  propLogic20 _ _ fact193 («conditional_rule.closed-extension-finite» (X := (sp12)))
private theorem fact938 : ¬(Countable (sp3)) :=
  propLogic20 _ _ fact195 («conditional_rule.closed-extension-countable» (X := (sp12)))
private theorem fact939 : FirstCountableTopology (sp3) :=
  propLogic6 _ _ fact197 («conditional_rule.closed-extension-first-countable» (X := (sp12)))
private theorem fact940 : ¬(SecondCountableTopology (sp3)) :=
  propLogic20 _ _ fact199 («conditional_rule.closed-extension-second-countable» (X := (sp12)))
private theorem fact941 : BaireSpace (sp3) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp12)))
private theorem fact942 : T0Space (sp3) :=
  propLogic6 _ _ fact202 («conditional_rule.closed-extension-t0» (X := (sp12)))
private theorem fact943 : TopologyByExample.TDSpace (sp17) :=
  propLogic6 _ _ fact227 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact944 : ¬(T1Space (sp17)) :=
  have _h1947 : Nonempty (sp43) := condition328
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact945 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h1950 : Nonempty (sp43) := condition328
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact946 : ¬(T2Space (sp17)) :=
  have _h1953 : Nonempty (sp43) := condition328
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact947 : TopologyByExample.DSpace (sp17) :=
  propLogic6 _ _ fact231 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact948 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic20 _ _ fact232 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact949 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic20 _ _ fact233 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact950 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic19 _ _ fact234 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact951 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic29 _ _ _ fact235 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact952 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic20 _ _ fact236 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact953 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic20 _ _ fact237 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact954 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic20 _ _ fact238 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact955 : ¬(CompactSpace (sp17)) :=
  propLogic20 _ _ fact239 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact956 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic20 _ _ fact240 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact957 : ¬(PrespectralSpace (sp17)) :=
  propLogic20 _ _ fact241 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact958 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic20 _ _ fact242 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact959 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic20 _ _ fact243 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact960 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h1982 : Nonempty (sp43) := condition328
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact961 : ¬(Finite (sp17)) :=
  propLogic20 _ _ fact245 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact962 : ¬(Countable (sp17)) :=
  propLogic20 _ _ fact246 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact963 : FirstCountableTopology (sp17) :=
  propLogic6 _ _ fact247 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact964 : ¬(SecondCountableTopology (sp17)) :=
  propLogic20 _ _ fact248 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact965 : BaireSpace (sp17) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact966 : T0Space (sp17) :=
  propLogic6 _ _ fact250 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact967 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic18 _ _ _ Shared00.fact851 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact968 : ¬(T1Space (sp36)) :=
  propLogic18 _ _ _ Shared00.fact853 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact969 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic18 _ _ _ Shared00.fact844 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact970 : ¬(T2Space (sp36)) :=
  propLogic18 _ _ _ Shared00.fact854 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact971 : TopologyByExample.DSpace (sp36) :=
  propLogic24 _ _ _ fact169 Shared00.fact842 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact972 : TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact973 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic24 _ _ _ fact972 Shared00.fact855 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact974 : TopologyByExample.SoberSpace (sp36) :=
  propLogic24 _ _ _ fact113 Shared00.fact850 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact975 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic23 _ _ _ fact91 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact976 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic23 _ _ _ fact99 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact977 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic23 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact978 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic23 _ _ _ fact111 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact979 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic23 _ _ _ fact114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact980 : ¬(CompactSpace (sp36)) :=
  propLogic23 _ _ _ fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact981 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic23 _ _ _ fact110 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact982 : ¬(PrespectralSpace (sp36)) :=
  propLogic23 _ _ _ fact106 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact983 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic18 _ _ _ Shared00.fact836 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact984 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic23 _ _ _ fact122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact985 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic23 _ _ _ fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact986 : ¬(Finite (sp36)) :=
  propLogic23 _ _ _ fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact987 : ¬(Countable (sp36)) :=
  propLogic23 _ _ _ fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact988 : FirstCountableTopology (sp36) :=
  propLogic24 _ _ _ fact131 Shared00.fact843 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact989 : ¬(SecondCountableTopology (sp36)) :=
  propLogic23 _ _ _ fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact990 : BaireSpace (sp36) :=
  propLogic24 _ _ _ fact916 Shared00.fact831 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact991 : T0Space (sp36) :=
  propLogic24 _ _ _ fact139 Shared00.fact852 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact992 : TopologyByExample.TDSpace (sp54) :=
  propLogic9 _ _ _ fact98 Shared03.fact567 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact993 : ¬(T1Space (sp54)) :=
  have _h2049 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2050 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic25 _ _ _ Shared03.fact654 («conditional_rule.product-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact994 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2053 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2054 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic84 _ _ _ Shared01.fact440 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact995 : ¬(T2Space (sp54)) :=
  have _h2057 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2058 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic25 _ _ _ Shared01.fact447 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact996 : TopologyByExample.DSpace (sp54) :=
  propLogic9 _ _ _ fact169 Shared03.fact530 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact997 : TopologyByExample.SoberSpace (sp54) :=
  propLogic9 _ _ _ fact113 Shared03.fact531 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact998 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic4 _ _ fact997 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact999 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h2067 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2068 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact91 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1000 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h2071 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2072 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic28 _ _ _ _ _ fact99 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1001 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h2075 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2076 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact107 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1002 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h2079 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2080 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact111 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1003 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  have _h2083 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2084 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact114 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1004 : ¬(CompactSpace (sp54)) :=
  have _h2087 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2088 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact117 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1005 : ¬(LocallyCompactSpace (sp54)) :=
  have _h2091 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2092 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic50 _ _ _ fact110 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1006 : ¬(PrespectralSpace (sp54)) :=
  have _h2095 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2096 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact106 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1007 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h2099 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2100 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic63 _ _ _ _ _ Shared03.fact114 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1008 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h2103 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2104 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact122 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1009 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2107 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2108 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact105 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1010 : ¬(Finite (sp54)) :=
  have _h2111 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2112 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact125 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1011 : ¬(Countable (sp54)) :=
  have _h2115 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2116 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact129 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1012 : FirstCountableTopology (sp54) :=
  propLogic9 _ _ _ fact131 Shared03.fact554 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1013 : ¬(SecondCountableTopology (sp54)) :=
  have _h2121 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic26 _ _ fact136 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1014 : BaireSpace (sp54) :=
  have _h2124 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2125 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic51 _ _ _ _ _ _ _ fact916 Shared03.fact136 Shared03.fact532 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1015 : T0Space (sp54) :=
  propLogic9 _ _ _ fact139 Shared03.fact196 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1016 : TopologyByExample.TDSpace (sp57) :=
  propLogic10 _ _ _ fact98 Shared03.fact393 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1017 : T1Space (sp57) :=
  propLogic10 _ _ _ fact97 Shared03.fact338 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1018 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h2134 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2135 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic44 _ _ _ Shared03.fact616 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1019 : ¬(T2Space (sp57)) :=
  have _h2138 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2139 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact620 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1020 : TopologyByExample.SoberSpace (sp57) :=
  propLogic10 _ _ _ fact113 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1021 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic4 _ _ fact1020 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp57)))
private theorem fact1022 : ¬(AlexandrovDiscrete (sp57)) :=
  have _h2146 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2147 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact341 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1023 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have _h2150 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2151 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic46 _ _ _ _ _ Shared03.fact383 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1024 : ¬(TopologyByExample.BSpace (sp57)) :=
  have _h2154 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2155 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact347 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1025 : ¬(TopologyByExample.CSpace (sp57)) :=
  have _h2158 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2159 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact346 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1026 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h2162 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2163 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact339 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1027 : ¬(Finite (sp57)) :=
  have _h2166 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2167 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact369 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1028 : BaireSpace (sp57) :=
  have _h2170 : Nonempty TopologyByExample.HalfDisc := condition178
  have _h2171 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic59 _ _ _ _ _ _ _ fact916 Shared03.fact496 Shared03.fact498 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1029 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic41 _ _ fact251 («conditional_rule.closed-extension-t-d» (X := (sp10)))
private theorem fact1030 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic41 _ _ fact256 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1031 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact1030 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1032 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic41 _ _ fact267 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1033 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact1032 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1034 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp10)))
private theorem fact1035 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  have _h2188 : Nonempty (sp28) := condition252
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp28)))
private theorem fact1036 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic26 _ _ fact1035 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp10)))
private theorem fact1037 : ¬(T2Space (sp1)) :=
  propLogic34 _ _ _ fact1034 fact1036 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1038 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic41 _ _ fact257 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1039 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic41 _ _ fact258 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1040 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic26 _ _ fact259 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1041 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic97 _ _ _ fact260 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1042 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic41 _ _ fact261 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1043 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic41 _ _ fact262 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1044 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic41 _ _ fact263 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1045 : CompactSpace (sp1) :=
  propLogic42 _ _ fact264 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1046 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic41 _ _ fact265 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1047 : ¬(PrespectralSpace (sp1)) :=
  propLogic41 _ _ fact266 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1048 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic41 _ _ fact268 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1049 : PreconnectedSpace (sp1) :=
  propLogic5 _ _ fact1034 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact1050 : ¬(SecondCountableTopology (sp1)) :=
  propLogic41 _ _ fact273 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1051 : ¬(IndiscreteTopology (sp1)) :=
  propLogic3 _ _ fact1050 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp1)))
private theorem fact1052 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic32 _ _ _ fact1049 fact1051 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp1)))
private theorem fact1053 : ¬(Finite (sp1)) :=
  propLogic41 _ _ fact270 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1054 : ¬(Countable (sp1)) :=
  propLogic41 _ _ fact271 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1055 : FirstCountableTopology (sp1) :=
  propLogic42 _ _ fact272 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1056 : BaireSpace (sp1) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1057 : T0Space (sp1) :=
  propLogic42 _ _ fact275 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1058 : TopologyByExample.TDSpace (sp8) :=
  propLogic6 _ _ fact894 («conditional_rule.open-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1059 : Nonempty (sp24) := by
  have h2236 : Nonempty TopologyByExample.HalfDisc := condition178
  let : Nonempty TopologyByExample.HalfDisc := h2236
  have h2235 : Nonempty (sp24) := inferInstance
  exact h2235
private theorem fact1060 : ¬(T1Space (sp8)) :=
  have _h2237 : Nonempty (sp24) := condition1059
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp24)))
private theorem fact1061 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2240 : Nonempty (sp24) := condition1059
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp24)))
private theorem fact1062 : ¬(T2Space (sp8)) :=
  have _h2243 : Nonempty (sp24) := condition1059
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp24)))
private theorem fact1063 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic20 _ _ fact898 («conditional_rule.open-extension-d-space» (X := (sp24)))
private theorem fact1064 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic20 _ _ fact899 («conditional_rule.open-extension-well-filtered» (X := (sp24)))
private theorem fact1065 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic20 _ _ fact900 («conditional_rule.open-extension-sober» (X := (sp24)))
private theorem fact1066 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic20 _ _ fact901 («conditional_rule.open-extension-alexandrov» (X := (sp24)))
private theorem fact1067 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic20 _ _ fact902 («conditional_rule.open-extension-scott» (X := (sp24)))
private theorem fact1068 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic20 _ _ fact903 («conditional_rule.open-extension-b-space» (X := (sp24)))
private theorem fact1069 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic20 _ _ fact904 («conditional_rule.open-extension-c-space» (X := (sp24)))
private theorem fact1070 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic20 _ _ fact905 («conditional_rule.open-extension-core-compact» (X := (sp24)))
private theorem fact1071 : CompactSpace (sp8) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp24)))
private theorem fact1072 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic20 _ _ fact907 («conditional_rule.open-extension-locally-compact» (X := (sp24)))
private theorem fact1073 : ¬(PrespectralSpace (sp8)) :=
  propLogic20 _ _ fact908 («conditional_rule.open-extension-compact-open-basis» (X := (sp24)))
private theorem fact1074 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic20 _ _ fact909 («conditional_rule.open-extension-coherent» (X := (sp24)))
private theorem fact1075 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic20 _ _ fact910 («conditional_rule.open-extension-noetherian» (X := (sp24)))
private theorem fact1076 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2272 : Nonempty (sp24) := condition1059
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact1077 : ¬(Finite (sp8)) :=
  propLogic20 _ _ fact912 («conditional_rule.open-extension-finite» (X := (sp24)))
private theorem fact1078 : ¬(Countable (sp8)) :=
  propLogic20 _ _ fact913 («conditional_rule.open-extension-countable» (X := (sp24)))
private theorem fact1079 : FirstCountableTopology (sp8) :=
  propLogic6 _ _ fact914 («conditional_rule.open-extension-first-countable» (X := (sp24)))
private theorem fact1080 : ¬(SecondCountableTopology (sp8)) :=
  propLogic20 _ _ fact915 («conditional_rule.open-extension-second-countable» (X := (sp24)))
private theorem fact1081 : BaireSpace (sp8) :=
  propLogic6 _ _ fact917 («conditional_rule.open-extension-baire» (X := (sp24)))
private theorem fact1082 : T0Space (sp8) :=
  propLogic6 _ _ fact918 («conditional_rule.open-extension-t0» (X := (sp24)))
private theorem fact1083 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic41 _ _ fact301 («conditional_rule.closed-extension-t-d» (X := (sp5)))
private theorem fact1084 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact1083 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1085 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic41 _ _ fact318 («conditional_rule.closed-extension-coherent» (X := (sp5)))
private theorem fact1086 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic1 _ _ fact1085 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1087 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp5)))
private theorem fact1088 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h2299 : Nonempty (sp12) := condition303
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp12)))
private theorem fact1089 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic26 _ _ fact1088 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp5)))
private theorem fact1090 : ¬(T2Space (sp0)) :=
  propLogic34 _ _ _ fact1087 fact1089 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1091 : TopologyByExample.DSpace (sp0) :=
  propLogic42 _ _ fact307 («conditional_rule.closed-extension-d-space» (X := (sp5)))
private theorem fact1092 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic41 _ _ fact308 («conditional_rule.closed-extension-well-filtered» (X := (sp5)))
private theorem fact1093 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic41 _ _ fact309 («conditional_rule.closed-extension-sober» (X := (sp5)))
private theorem fact1094 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic26 _ _ fact310 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp5)))
private theorem fact1095 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic97 _ _ _ fact311 («conditional_rule.closed-extension-scott» (X := (sp5)))
private theorem fact1096 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic41 _ _ fact312 («conditional_rule.closed-extension-b-space» (X := (sp5)))
private theorem fact1097 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic41 _ _ fact313 («conditional_rule.closed-extension-c-space» (X := (sp5)))
private theorem fact1098 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic41 _ _ fact314 («conditional_rule.closed-extension-core-compact» (X := (sp5)))
private theorem fact1099 : CompactSpace (sp0) :=
  propLogic42 _ _ fact315 («conditional_rule.closed-extension-compact» (X := (sp5)))
private theorem fact1100 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic41 _ _ fact316 («conditional_rule.closed-extension-locally-compact» (X := (sp5)))
private theorem fact1101 : ¬(PrespectralSpace (sp0)) :=
  propLogic41 _ _ fact317 («conditional_rule.closed-extension-compact-open-basis» (X := (sp5)))
private theorem fact1102 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic41 _ _ fact319 («conditional_rule.closed-extension-noetherian» (X := (sp5)))
private theorem fact1103 : PreconnectedSpace (sp0) :=
  propLogic5 _ _ fact1087 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact1104 : ¬(SecondCountableTopology (sp0)) :=
  propLogic41 _ _ fact324 («conditional_rule.closed-extension-second-countable» (X := (sp5)))
private theorem fact1105 : ¬(IndiscreteTopology (sp0)) :=
  propLogic3 _ _ fact1104 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp0)))
private theorem fact1106 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic32 _ _ _ fact1103 fact1105 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp0)))
private theorem fact1107 : ¬(Finite (sp0)) :=
  propLogic41 _ _ fact321 («conditional_rule.closed-extension-finite» (X := (sp5)))
private theorem fact1108 : ¬(Countable (sp0)) :=
  propLogic41 _ _ fact322 («conditional_rule.closed-extension-countable» (X := (sp5)))
private theorem fact1109 : FirstCountableTopology (sp0) :=
  propLogic42 _ _ fact323 («conditional_rule.closed-extension-first-countable» (X := (sp5)))
private theorem fact1110 : BaireSpace (sp0) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp5)))
private theorem fact1111 : T0Space (sp0) :=
  propLogic42 _ _ fact326 («conditional_rule.closed-extension-t0» (X := (sp5)))
private theorem fact1112 : TopologyByExample.TDSpace (sp6) :=
  propLogic42 _ _ fact327 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1113 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact1114 : PreconnectedSpace (sp6) :=
  propLogic5 _ _ fact1113 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp6)))
private theorem fact1115 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic21 _ («conditional_rule.closed-extension-isolated-point» (X := (sp21)))
private theorem fact1116 : PreconnectedSpace (sp21) :=
  propLogic21 _ («conditional_rule.open-extension-connected» (X := (sp43)))
private theorem fact1117 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact1118 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact1117 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1119 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic32 _ _ _ fact87 fact1118 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
private theorem fact1120 : ¬(TotallyDisconnectedSpace (sp43)) :=
  propLogic70 _ _ _ fact1119 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1121 : ¬(TopologyByExample.HasDispersionPoint (sp21)) :=
  propLogic114 _ _ fact1120 («conditional_rule.open-extension-dispersion-point» (X := (sp43)))
private theorem fact1122 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
private theorem fact1123 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic115 _ _ _ fact1122 fact133 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
private theorem fact1124 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact1123 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
private theorem fact1125 : ¬(CompletelyNormalSpace (sp43)) :=
  propLogic70 _ _ _ fact1124 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1126 : ¬(CompletelyNormalSpace (sp21)) :=
  propLogic20 _ _ fact1125 («conditional_rule.open-extension-completely-normal» (X := (sp43)))
private theorem fact1127 : ¬(TopologyByExample.BiconnectedSpace (sp21)) :=
  propLogic116 _ _ _ _ fact329 fact1121 fact1126 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp21)) (h1 := h1) (h3 := h3))
private theorem fact1128 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic117 _ _ _ fact1116 fact1127 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp21)))
private theorem fact1129 : ¬(Subsingleton (sp6)) :=
  propLogic1 _ _ fact1128 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp6)))
private theorem fact1130 : ¬(T1Space (sp6)) :=
  propLogic43 _ _ _ _ fact1114 fact1115 fact1129 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp6)))
private theorem fact1131 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic41 _ _ fact343 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1132 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic1 _ _ fact1131 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp6)))
private theorem fact1133 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h2388 : Nonempty (sp43) := condition328
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp43)))
private theorem fact1134 : ¬(TopologyByExample.ArcConnectedSpace (sp6)) :=
  propLogic26 _ _ fact1133 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact1135 : ¬(T2Space (sp6)) :=
  propLogic34 _ _ _ fact1113 fact1134 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp6)))
private theorem fact1136 : TopologyByExample.DSpace (sp6) :=
  propLogic42 _ _ fact332 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1137 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic41 _ _ fact333 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1138 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic41 _ _ fact334 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1139 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic26 _ _ fact335 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1140 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic97 _ _ _ fact336 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1141 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic41 _ _ fact337 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1142 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic41 _ _ fact338 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1143 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic41 _ _ fact339 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1144 : CompactSpace (sp6) :=
  propLogic42 _ _ fact340 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1145 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic41 _ _ fact341 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1146 : ¬(PrespectralSpace (sp6)) :=
  propLogic41 _ _ fact342 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1147 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic41 _ _ fact344 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1148 : ¬(SecondCountableTopology (sp6)) :=
  propLogic41 _ _ fact349 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1149 : ¬(IndiscreteTopology (sp6)) :=
  propLogic3 _ _ fact1148 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp6)))
private theorem fact1150 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic32 _ _ _ fact1114 fact1149 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp6)))
private theorem fact1151 : ¬(Finite (sp6)) :=
  propLogic41 _ _ fact346 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1152 : ¬(Countable (sp6)) :=
  propLogic41 _ _ fact347 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1153 : FirstCountableTopology (sp6) :=
  propLogic42 _ _ fact348 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1154 : BaireSpace (sp6) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1155 : T0Space (sp6) :=
  propLogic42 _ _ fact351 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1156 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic20 _ _ fact967 («conditional_rule.open-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1157 : Nonempty (sp36) := by
  have h2436 : Nonempty TopologyByExample.HalfDisc := condition178
  let : Nonempty TopologyByExample.HalfDisc := h2436
  have h2435 : Nonempty (sp36) := inferInstance
  exact h2435
private theorem fact1158 : ¬(T1Space (sp16)) :=
  have _h2437 : Nonempty (sp36) := condition1157
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp36)))
private theorem fact1159 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h2440 : Nonempty (sp36) := condition1157
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp36)))
private theorem fact1160 : ¬(T2Space (sp16)) :=
  have _h2443 : Nonempty (sp36) := condition1157
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp36)))
private theorem fact1161 : TopologyByExample.DSpace (sp16) :=
  propLogic6 _ _ fact971 («conditional_rule.open-extension-d-space» (X := (sp36)))
private theorem fact1162 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic6 _ _ fact973 («conditional_rule.open-extension-well-filtered» (X := (sp36)))
private theorem fact1163 : TopologyByExample.SoberSpace (sp16) :=
  propLogic6 _ _ fact974 («conditional_rule.open-extension-sober» (X := (sp36)))
private theorem fact1164 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic20 _ _ fact975 («conditional_rule.open-extension-alexandrov» (X := (sp36)))
private theorem fact1165 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic20 _ _ fact976 («conditional_rule.open-extension-scott» (X := (sp36)))
private theorem fact1166 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic20 _ _ fact977 («conditional_rule.open-extension-b-space» (X := (sp36)))
private theorem fact1167 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic20 _ _ fact978 («conditional_rule.open-extension-c-space» (X := (sp36)))
private theorem fact1168 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic20 _ _ fact979 («conditional_rule.open-extension-core-compact» (X := (sp36)))
private theorem fact1169 : CompactSpace (sp16) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp36)))
private theorem fact1170 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic20 _ _ fact981 («conditional_rule.open-extension-locally-compact» (X := (sp36)))
private theorem fact1171 : ¬(PrespectralSpace (sp16)) :=
  propLogic20 _ _ fact982 («conditional_rule.open-extension-compact-open-basis» (X := (sp36)))
private theorem fact1172 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic20 _ _ fact983 («conditional_rule.open-extension-coherent» (X := (sp36)))
private theorem fact1173 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic20 _ _ fact984 («conditional_rule.open-extension-noetherian» (X := (sp36)))
private theorem fact1174 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h2472 : Nonempty (sp36) := condition1157
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1175 : ¬(Finite (sp16)) :=
  propLogic20 _ _ fact986 («conditional_rule.open-extension-finite» (X := (sp36)))
private theorem fact1176 : ¬(Countable (sp16)) :=
  propLogic20 _ _ fact987 («conditional_rule.open-extension-countable» (X := (sp36)))
private theorem fact1177 : FirstCountableTopology (sp16) :=
  propLogic6 _ _ fact988 («conditional_rule.open-extension-first-countable» (X := (sp36)))
private theorem fact1178 : ¬(SecondCountableTopology (sp16)) :=
  propLogic20 _ _ fact989 («conditional_rule.open-extension-second-countable» (X := (sp36)))
private theorem fact1179 : BaireSpace (sp16) :=
  propLogic6 _ _ fact990 («conditional_rule.open-extension-baire» (X := (sp36)))
private theorem fact1180 : T0Space (sp16) :=
  propLogic6 _ _ fact991 («conditional_rule.open-extension-t0» (X := (sp36)))
private theorem fact1181 : TopologyByExample.TDSpace (sp31) :=
  propLogic6 _ _ fact1016 («conditional_rule.open-extension-t-d» (X := (sp57)))
private theorem fact1182 : ¬(T1Space (sp31)) :=
  have _h2489 : Nonempty (sp57) := condition302
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1183 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2492 : Nonempty (sp57) := condition302
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1184 : ¬(T2Space (sp31)) :=
  have _h2495 : Nonempty (sp57) := condition302
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1185 : TopologyByExample.DSpace (sp31) :=
  propLogic6 _ _ fact170 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1186 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic6 _ _ fact1021 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1187 : TopologyByExample.SoberSpace (sp31) :=
  propLogic6 _ _ fact1020 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1188 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic20 _ _ fact1022 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1189 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic20 _ _ fact1023 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1190 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic20 _ _ fact1024 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1191 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic20 _ _ fact1025 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1192 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic20 _ _ fact180 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1193 : CompactSpace (sp31) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1194 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic20 _ _ fact184 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1195 : ¬(PrespectralSpace (sp31)) :=
  propLogic20 _ _ fact186 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1196 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic20 _ _ fact188 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1197 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic20 _ _ fact190 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1198 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2524 : Nonempty (sp57) := condition302
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1199 : ¬(Finite (sp31)) :=
  propLogic20 _ _ fact1027 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1200 : ¬(Countable (sp31)) :=
  propLogic20 _ _ fact194 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1201 : FirstCountableTopology (sp31) :=
  propLogic6 _ _ fact196 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1202 : ¬(SecondCountableTopology (sp31)) :=
  propLogic20 _ _ fact198 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1203 : BaireSpace (sp31) :=
  propLogic6 _ _ fact1028 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1204 : T0Space (sp31) :=
  propLogic6 _ _ fact201 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1205 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic41 _ _ Shared00.fact423 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1206 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic41 _ _ Shared00.fact390 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1207 : ¬(T1Space (sp4)) :=
  propLogic1 _ _ fact1206 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp4)))
private theorem fact1208 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic41 _ _ Shared00.fact368 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1209 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic1 _ _ fact1208 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact1210 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1211 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) := by
  have h2554 : Nonempty TopologyByExample.LongRay := condition689
  let : Nonempty TopologyByExample.LongRay := h2554
  have h2553 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) := inferInstance
  exact h2553
private theorem fact1212 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  have _h2555 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) := condition1211
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1213 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic26 _ _ fact1212 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1214 : ¬(T2Space (sp4)) :=
  propLogic34 _ _ _ fact1210 fact1213 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1215 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic41 _ _ Shared00.fact434 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1216 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic41 _ _ Shared00.fact419 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1217 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic26 _ _ Shared00.fact349 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1218 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic97 _ _ _ Shared00.fact412 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1219 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic41 _ _ Shared00.fact358 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1220 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic41 _ _ Shared00.fact362 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1221 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic42 _ _ Shared00.fact381 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1222 : CompactSpace (sp4) :=
  propLogic42 _ _ Shared00.fact369 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1223 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic41 _ _ Shared00.fact406 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1224 : ¬(PrespectralSpace (sp4)) :=
  propLogic41 _ _ Shared00.fact371 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1225 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic41 _ _ Shared00.fact409 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1226 : PreconnectedSpace (sp4) :=
  propLogic5 _ _ fact1210 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1227 : ¬(SecondCountableTopology (sp4)) :=
  propLogic41 _ _ Shared00.fact415 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1228 : ¬(IndiscreteTopology (sp4)) :=
  propLogic3 _ _ fact1227 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp4)))
private theorem fact1229 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic32 _ _ _ fact1226 fact1228 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1230 : ¬(Finite (sp4)) :=
  propLogic41 _ _ Shared00.fact394 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1231 : ¬(Countable (sp4)) :=
  propLogic41 _ _ Shared00.fact386 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1232 : FirstCountableTopology (sp4) :=
  propLogic42 _ _ Shared00.fact402 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1233 : BaireSpace (sp4) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1234 : T0Space (sp4) :=
  propLogic42 _ _ Shared00.fact430 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))
private theorem fact1235 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic20 _ _ fact352 («conditional_rule.closed-extension-t-d» (X := (sp11)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1236 : Nonempty (sp55) := by
  have h2604 : Nonempty TopologyByExample.Helly.Space := condition386
  let : Nonempty TopologyByExample.Helly.Space := h2604
  have h2605 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2605
  have h2603 : Nonempty (sp55) := inferInstance
  exact h2603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1237 : Nonempty (sp11) := by
  have h2606 : Nonempty (sp55) := condition1236
  let : Nonempty (sp55) := h2606
  have h2602 : Nonempty (sp11) := inferInstance
  exact h2602
private theorem fact1238 : ¬(T1Space (sp2)) :=
  have _h2607 : Nonempty (sp11) := condition1237
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp11)))
private theorem fact1239 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h2610 : Nonempty (sp11) := condition1237
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp11)))
private theorem fact1240 : ¬(T2Space (sp2)) :=
  have _h2613 : Nonempty (sp11) := condition1237
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp11)))
private theorem fact1241 : TopologyByExample.DSpace (sp2) :=
  propLogic6 _ _ fact360 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact1242 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic20 _ _ fact361 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact1243 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic20 _ _ fact362 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact1244 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic19 _ _ fact363 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact1245 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic29 _ _ _ fact364 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact1246 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic20 _ _ fact365 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact1247 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic20 _ _ fact366 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact1248 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic6 _ _ fact373 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact1249 : CompactSpace (sp2) :=
  propLogic6 _ _ fact375 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact1250 : LocallyCompactSpace (sp2) :=
  propLogic6 _ _ fact377 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact1251 : ¬(PrespectralSpace (sp2)) :=
  propLogic20 _ _ fact388 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact1252 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic20 _ _ fact390 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact1253 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic20 _ _ fact392 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact1254 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h2642 : Nonempty (sp11) := condition1237
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp11)))
private theorem fact1255 : ¬(Finite (sp2)) :=
  propLogic20 _ _ fact394 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact1256 : ¬(Countable (sp2)) :=
  propLogic20 _ _ fact396 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact1257 : FirstCountableTopology (sp2) :=
  propLogic6 _ _ fact399 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact1258 : ¬(SecondCountableTopology (sp2)) :=
  propLogic20 _ _ fact403 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact1259 : BaireSpace (sp2) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact1260 : T0Space (sp2) :=
  propLogic6 _ _ fact407 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact1261 : TopologyByExample.TDSpace (sp14) :=
  propLogic6 _ _ fact444 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1262 : Nonempty (sp40) := by
  have h2660 : Nonempty TopologyByExample.Helly.Space := condition386
  let : Nonempty TopologyByExample.Helly.Space := h2660
  have h2659 : Nonempty (sp40) := inferInstance
  exact h2659
private theorem fact1263 : ¬(T1Space (sp14)) :=
  have _h2661 : Nonempty (sp40) := condition1262
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1264 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2664 : Nonempty (sp40) := condition1262
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1265 : ¬(T2Space (sp14)) :=
  have _h2667 : Nonempty (sp40) := condition1262
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1266 : TopologyByExample.DSpace (sp14) :=
  propLogic6 _ _ fact448 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1267 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic20 _ _ fact449 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1268 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic20 _ _ fact450 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1269 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic19 _ _ fact451 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1270 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic29 _ _ _ fact452 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1271 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic20 _ _ fact453 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1272 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic20 _ _ fact454 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1273 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic6 _ _ fact455 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1274 : CompactSpace (sp14) :=
  propLogic6 _ _ fact456 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1275 : LocallyCompactSpace (sp14) :=
  propLogic6 _ _ fact457 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1276 : ¬(PrespectralSpace (sp14)) :=
  propLogic20 _ _ fact458 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1277 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic20 _ _ fact459 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1278 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic20 _ _ fact460 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1279 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2696 : Nonempty (sp40) := condition1262
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1280 : ¬(Finite (sp14)) :=
  propLogic20 _ _ fact462 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1281 : ¬(Countable (sp14)) :=
  propLogic20 _ _ fact463 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1282 : FirstCountableTopology (sp14) :=
  propLogic6 _ _ fact464 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1283 : ¬(SecondCountableTopology (sp14)) :=
  propLogic20 _ _ fact465 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1284 : BaireSpace (sp14) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1285 : T0Space (sp14) :=
  propLogic6 _ _ fact467 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1286 : TopologyByExample.TDSpace (sp53) :=
  propLogic9 _ _ _ fact408 Shared03.fact567 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1287 : ¬(T1Space (sp53)) :=
  have _h2713 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2714 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic25 _ _ _ Shared03.fact654 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1288 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h2717 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2718 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic84 _ _ _ Shared01.fact440 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1289 : ¬(T2Space (sp53)) :=
  have _h2721 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2722 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic25 _ _ _ Shared01.fact447 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1290 : TopologyByExample.DSpace (sp53) :=
  propLogic9 _ _ _ fact358 Shared03.fact530 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1291 : TopologyByExample.SoberSpace (sp53) :=
  propLogic9 _ _ _ fact433 Shared03.fact531 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1292 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic4 _ _ fact1291 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp53)))
private theorem fact1293 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h2731 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2732 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact420 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1294 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h2735 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2736 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic28 _ _ _ _ _ fact422 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1295 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h2739 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2740 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact425 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1296 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h2743 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2744 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact424 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1297 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic9 _ _ _ fact371 Shared03.fact137 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1298 : CompactSpace (sp53) :=
  propLogic9 _ _ _ fact367 Shared03.fact539 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1299 : LocallyCompactSpace (sp53) :=
  propLogic9 _ _ _ fact370 Shared03.fact136 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1300 : ¬(PrespectralSpace (sp53)) :=
  have _h2753 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2754 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact385 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1301 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h2757 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2758 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic63 _ _ _ _ _ Shared03.fact114 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1302 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h2761 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2762 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact434 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1303 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h2765 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2766 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact384 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1304 : ¬(Finite (sp53)) :=
  have _h2769 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2770 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact437 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1305 : ¬(Countable (sp53)) :=
  have _h2773 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2774 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic17 _ _ _ fact418 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1306 : FirstCountableTopology (sp53) :=
  propLogic9 _ _ _ fact397 Shared03.fact554 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1307 : ¬(SecondCountableTopology (sp53)) :=
  have _h2779 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic26 _ _ fact401 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1308 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact367 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact1309 : BaireSpace TopologyByExample.Helly.Space :=
  propLogic9 _ _ _ fact1308 fact369 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.Helly.Space)))
private theorem fact1310 : BaireSpace (sp53) :=
  have _h2786 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2787 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition793
  propLogic51 _ _ _ _ _ _ _ fact1309 Shared03.fact136 Shared03.fact532 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1311 : T0Space (sp53) :=
  propLogic9 _ _ _ fact405 Shared03.fact196 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1312 : TopologyByExample.TDSpace (sp55) :=
  propLogic10 _ _ _ fact408 Shared03.fact393 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1313 : T1Space (sp55) :=
  propLogic10 _ _ _ fact357 Shared03.fact338 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1314 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2796 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2797 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic44 _ _ _ Shared03.fact616 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1315 : ¬(T2Space (sp55)) :=
  have _h2800 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2801 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact620 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1316 : TopologyByExample.SoberSpace (sp55) :=
  propLogic10 _ _ _ fact433 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1317 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic4 _ _ fact1316 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp55)))
private theorem fact1318 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h2808 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2809 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact341 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1319 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h2812 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2813 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic46 _ _ _ _ _ Shared03.fact383 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1320 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h2816 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2817 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact347 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1321 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h2820 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2821 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact346 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1322 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2824 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2825 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact339 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1323 : ¬(Finite (sp55)) :=
  have _h2828 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2829 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic18 _ _ _ Shared03.fact369 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1324 : BaireSpace (sp55) :=
  have _h2832 : Nonempty TopologyByExample.Helly.Space := condition386
  have _h2833 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition179
  propLogic59 _ _ _ _ _ _ _ fact1309 Shared03.fact496 Shared03.fact498 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1325 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic20 _ _ fact468 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1326 : ¬(T1Space (sp38)) :=
  have _h2838 : Nonempty (sp63) := condition614
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1327 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h2841 : Nonempty (sp63) := condition614
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1328 : ¬(T2Space (sp38)) :=
  have _h2844 : Nonempty (sp63) := condition614
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1329 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic20 _ _ fact472 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1330 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic20 _ _ fact473 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1331 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic20 _ _ fact474 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1332 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic19 _ _ fact475 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1333 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic29 _ _ _ fact476 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1334 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic20 _ _ fact477 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1335 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic20 _ _ fact478 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1336 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic20 _ _ fact479 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1337 : ¬(CompactSpace (sp38)) :=
  propLogic20 _ _ fact480 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1338 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic20 _ _ fact481 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1339 : ¬(PrespectralSpace (sp38)) :=
  propLogic20 _ _ fact482 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1340 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic6 _ _ fact484 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1341 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic20 _ _ fact485 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1342 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h2873 : Nonempty (sp63) := condition614
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1343 : ¬(Finite (sp38)) :=
  propLogic20 _ _ fact487 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1344 : ¬(Countable (sp38)) :=
  propLogic20 _ _ fact488 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1345 : FirstCountableTopology (sp38) :=
  propLogic6 _ _ fact489 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1346 : ¬(SecondCountableTopology (sp38)) :=
  propLogic20 _ _ fact490 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1347 : BaireSpace (sp38) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1348 : T0Space (sp38) :=
  propLogic6 _ _ fact492 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1349 : TopologyByExample.TDSpace (sp52) :=
  propLogic24 _ _ _ fact98 Shared03.fact236 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1350 : ¬(T1Space (sp52)) :=
  propLogic18 _ _ _ Shared03.fact237 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1351 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic18 _ _ _ Shared03.fact234 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1352 : ¬(T2Space (sp52)) :=
  propLogic18 _ _ _ Shared03.fact238 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1353 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic18 _ _ _ Shared03.fact228 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1354 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic18 _ _ _ Shared03.fact233 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1355 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic18 _ _ _ Shared03.fact235 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1356 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic23 _ _ _ fact91 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1357 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic18 _ _ _ Shared03.fact229 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1358 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic23 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1359 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic23 _ _ _ fact111 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1360 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic23 _ _ _ fact114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1361 : ¬(CompactSpace (sp52)) :=
  propLogic23 _ _ _ fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1362 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic23 _ _ _ fact110 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1363 : ¬(PrespectralSpace (sp52)) :=
  propLogic23 _ _ _ fact106 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1364 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic24 _ _ _ fact483 Shared03.fact215 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1365 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic23 _ _ _ fact122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1366 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic18 _ _ _ Shared03.fact239 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1367 : ¬(Finite (sp52)) :=
  propLogic18 _ _ _ Shared03.fact230 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1368 : ¬(Countable (sp52)) :=
  propLogic18 _ _ _ Shared03.fact227 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1369 : FirstCountableTopology (sp52) :=
  propLogic24 _ _ _ fact131 Shared03.fact231 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1370 : ¬(SecondCountableTopology (sp52)) :=
  propLogic18 _ _ _ Shared03.fact222 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1371 : BaireSpace (sp52) :=
  propLogic24 _ _ _ fact916 Shared03.fact212 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1372 : T0Space (sp52) :=
  propLogic24 _ _ _ fact139 Shared03.fact232 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1373 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic20 _ _ fact517 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1374 : ¬(T1Space (sp22)) :=
  have _h2938 : Nonempty (sp46) := condition639
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1375 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2941 : Nonempty (sp46) := condition639
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1376 : ¬(T2Space (sp22)) :=
  have _h2944 : Nonempty (sp46) := condition639
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1377 : TopologyByExample.DSpace (sp22) :=
  propLogic6 _ _ fact521 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1378 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic20 _ _ fact522 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1379 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic20 _ _ fact523 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1380 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic19 _ _ fact524 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1381 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic29 _ _ _ fact525 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1382 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic20 _ _ fact526 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1383 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic20 _ _ fact527 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1384 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic20 _ _ fact528 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1385 : ¬(CompactSpace (sp22)) :=
  propLogic20 _ _ fact529 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1386 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic20 _ _ fact530 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1387 : ¬(PrespectralSpace (sp22)) :=
  propLogic20 _ _ fact531 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1388 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic6 _ _ fact532 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1389 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic20 _ _ fact533 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1390 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2973 : Nonempty (sp46) := condition639
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1391 : ¬(Finite (sp22)) :=
  propLogic20 _ _ fact535 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1392 : ¬(Countable (sp22)) :=
  propLogic20 _ _ fact536 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1393 : FirstCountableTopology (sp22) :=
  propLogic6 _ _ fact537 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1394 : ¬(SecondCountableTopology (sp22)) :=
  propLogic20 _ _ fact538 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1395 : BaireSpace (sp22) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1396 : T0Space (sp22) :=
  propLogic6 _ _ fact540 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1397 : TopologyByExample.TDSpace (sp49) :=
  propLogic6 _ _ fact565 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1398 : ¬(T1Space (sp49)) :=
  have _h2990 : Nonempty (sp68) := condition664
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1399 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2993 : Nonempty (sp68) := condition664
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1400 : ¬(T2Space (sp49)) :=
  have _h2996 : Nonempty (sp68) := condition664
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1401 : TopologyByExample.DSpace (sp49) :=
  propLogic6 _ _ fact569 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1402 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic20 _ _ fact570 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1403 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic20 _ _ fact571 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1404 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic19 _ _ fact572 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1405 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic29 _ _ _ fact573 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1406 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic20 _ _ fact574 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1407 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic20 _ _ fact575 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1408 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic20 _ _ fact576 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1409 : ¬(CompactSpace (sp49)) :=
  propLogic20 _ _ fact577 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1410 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic20 _ _ fact578 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1411 : ¬(PrespectralSpace (sp49)) :=
  propLogic20 _ _ fact579 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1412 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic6 _ _ fact580 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1413 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic20 _ _ fact581 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1414 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3025 : Nonempty (sp68) := condition664
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1415 : ¬(Finite (sp49)) :=
  propLogic20 _ _ fact583 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1416 : ¬(Countable (sp49)) :=
  propLogic20 _ _ fact584 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1417 : FirstCountableTopology (sp49) :=
  propLogic6 _ _ fact585 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1418 : ¬(SecondCountableTopology (sp49)) :=
  propLogic20 _ _ fact586 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1419 : BaireSpace (sp49) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1420 : T0Space (sp49) :=
  propLogic6 _ _ fact588 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1421 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic25 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1422 : ¬(T1Space (sp62)) :=
  propLogic25 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1423 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic25 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1424 : ¬(T2Space (sp62)) :=
  propLogic25 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1425 : TopologyByExample.DSpace (sp62) :=
  propLogic62 _ _ _ fact169 Shared03.fact500 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1426 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic62 _ _ _ fact972 Shared03.fact502 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1427 : TopologyByExample.SoberSpace (sp62) :=
  propLogic62 _ _ _ fact113 Shared03.fact501 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1428 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic17 _ _ _ fact91 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1429 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic17 _ _ _ fact99 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1430 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic17 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1431 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic17 _ _ _ fact111 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1432 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic17 _ _ _ fact114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1433 : ¬(CompactSpace (sp62)) :=
  propLogic17 _ _ _ fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1434 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic17 _ _ _ fact110 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1435 : ¬(PrespectralSpace (sp62)) :=
  propLogic17 _ _ _ fact106 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1436 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic62 _ _ _ fact483 Shared02.fact61 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1437 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic17 _ _ _ fact122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1438 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic17 _ _ _ fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1439 : ¬(Finite (sp62)) :=
  propLogic17 _ _ _ fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1440 : ¬(Countable (sp62)) :=
  propLogic17 _ _ _ fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1441 : FirstCountableTopology (sp62) :=
  propLogic62 _ _ _ fact131 Shared03.fact516 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1442 : ¬(SecondCountableTopology (sp62)) :=
  propLogic17 _ _ _ fact136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1443 : BaireSpace (sp62) :=
  propLogic62 _ _ _ fact916 Shared00.fact288 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1444 : T0Space (sp62) :=
  propLogic62 _ _ _ fact139 Shared03.fact98 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1445 : TopologyByExample.TDSpace (sp65) :=
  propLogic42 _ _ fact98 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1446 : ¬(T1Space (sp65)) :=
  have _h3090 : Nonempty TopologyByExample.HalfDisc := condition178
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1447 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h3093 : Nonempty TopologyByExample.HalfDisc := condition178
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1448 : ¬(T2Space (sp65)) :=
  have _h3096 : Nonempty TopologyByExample.HalfDisc := condition178
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1449 : TopologyByExample.DSpace (sp65) :=
  propLogic42 _ _ fact169 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1450 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic42 _ _ fact972 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1451 : TopologyByExample.SoberSpace (sp65) :=
  propLogic42 _ _ fact113 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1452 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic26 _ _ fact91 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HalfDisc)))
private theorem fact1453 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic97 _ _ _ fact99 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1454 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic41 _ _ fact107 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1455 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic41 _ _ fact111 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1456 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic41 _ _ fact114 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1457 : ¬(CompactSpace (sp65)) :=
  propLogic41 _ _ fact117 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1458 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic41 _ _ fact110 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1459 : ¬(PrespectralSpace (sp65)) :=
  propLogic41 _ _ fact106 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1460 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic42 _ _ fact483 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1461 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic41 _ _ fact122 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1462 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h3125 : Nonempty TopologyByExample.HalfDisc := condition178
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1463 : ¬(Finite (sp65)) :=
  propLogic41 _ _ fact125 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1464 : ¬(Countable (sp65)) :=
  propLogic41 _ _ fact129 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1465 : FirstCountableTopology (sp65) :=
  propLogic42 _ _ fact131 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1466 : ¬(SecondCountableTopology (sp65)) :=
  propLogic41 _ _ fact136 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1467 : BaireSpace (sp65) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1468 : T0Space (sp65) :=
  propLogic42 _ _ fact139 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1469 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic20 _ _ fact589 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1470 : ¬(T1Space (sp33)) :=
  have _h3142 : Nonempty (sp61) := condition690
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1471 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h3145 : Nonempty (sp61) := condition690
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1472 : ¬(T2Space (sp33)) :=
  have _h3148 : Nonempty (sp61) := condition690
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1473 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic20 _ _ fact593 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1474 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic20 _ _ fact594 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1475 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic20 _ _ fact595 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1476 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic19 _ _ fact596 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1477 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic29 _ _ _ fact597 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1478 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic20 _ _ fact598 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1479 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic20 _ _ fact599 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1480 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic6 _ _ fact600 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1481 : ¬(CompactSpace (sp33)) :=
  propLogic20 _ _ fact601 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1482 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic20 _ _ fact602 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1483 : ¬(PrespectralSpace (sp33)) :=
  propLogic20 _ _ fact603 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1484 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic6 _ _ fact604 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1485 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic20 _ _ fact605 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1486 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h3177 : Nonempty (sp61) := condition690
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1487 : ¬(Finite (sp33)) :=
  propLogic20 _ _ fact607 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1488 : ¬(Countable (sp33)) :=
  propLogic20 _ _ fact608 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1489 : FirstCountableTopology (sp33) :=
  propLogic6 _ _ fact609 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1490 : ¬(SecondCountableTopology (sp33)) :=
  propLogic20 _ _ fact610 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1491 : BaireSpace (sp33) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1492 : T0Space (sp33) :=
  propLogic6 _ _ fact612 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1493 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic41 _ _ fact613 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1494 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic41 _ _ fact618 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1495 : ¬(T1Space (sp15)) :=
  propLogic1 _ _ fact1494 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp15)))
private theorem fact1496 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic41 _ _ fact619 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1497 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic3 _ _ fact1496 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp15)))
private theorem fact1498 : TopologyByExample.PathPreconnectedSpace (sp15) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp41)))
private theorem fact1499 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp41)) :=
  have _h3206 : Nonempty (sp63) := condition614
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1500 : ¬(TopologyByExample.ArcConnectedSpace (sp15)) :=
  propLogic26 _ _ fact1499 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp41)))
private theorem fact1501 : ¬(T2Space (sp15)) :=
  propLogic34 _ _ _ fact1498 fact1500 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp15)))
private theorem fact1502 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic41 _ _ fact620 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1503 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic26 _ _ fact621 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1504 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic97 _ _ _ fact622 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1505 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic41 _ _ fact623 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1506 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic41 _ _ fact624 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1507 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic41 _ _ fact625 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1508 : CompactSpace (sp15) :=
  propLogic42 _ _ fact626 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1509 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic41 _ _ fact627 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1510 : ¬(PrespectralSpace (sp15)) :=
  propLogic41 _ _ fact628 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1511 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic42 _ _ fact629 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1512 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic41 _ _ fact630 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1513 : PreconnectedSpace (sp15) :=
  propLogic5 _ _ fact1498 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp15)))
private theorem fact1514 : ¬(SecondCountableTopology (sp15)) :=
  propLogic41 _ _ fact635 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1515 : ¬(IndiscreteTopology (sp15)) :=
  propLogic3 _ _ fact1514 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp15)))
private theorem fact1516 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic32 _ _ _ fact1513 fact1515 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp15)))
private theorem fact1517 : ¬(Finite (sp15)) :=
  propLogic41 _ _ fact632 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1518 : ¬(Countable (sp15)) :=
  propLogic41 _ _ fact633 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1519 : FirstCountableTopology (sp15) :=
  propLogic42 _ _ fact634 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1520 : BaireSpace (sp15) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1521 : T0Space (sp15) :=
  propLogic42 _ _ fact637 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1522 : TopologyByExample.TDSpace (sp27) :=
  propLogic6 _ _ fact1349 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1523 : Nonempty (sp52) := by
  have h3254 : Nonempty TopologyByExample.HalfDisc := condition178
  let : Nonempty TopologyByExample.HalfDisc := h3254
  have h3253 : Nonempty (sp52) := inferInstance
  exact h3253
private theorem fact1524 : ¬(T1Space (sp27)) :=
  have _h3255 : Nonempty (sp52) := condition1523
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact1525 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h3258 : Nonempty (sp52) := condition1523
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact1526 : ¬(T2Space (sp27)) :=
  have _h3261 : Nonempty (sp52) := condition1523
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact1527 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic20 _ _ fact1353 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact1528 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic20 _ _ fact1354 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact1529 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic20 _ _ fact1355 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact1530 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic20 _ _ fact1356 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact1531 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic20 _ _ fact1357 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact1532 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic20 _ _ fact1358 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact1533 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic20 _ _ fact1359 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact1534 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic20 _ _ fact1360 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact1535 : CompactSpace (sp27) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact1536 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic20 _ _ fact1362 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact1537 : ¬(PrespectralSpace (sp27)) :=
  propLogic20 _ _ fact1363 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact1538 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic6 _ _ fact1364 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact1539 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic20 _ _ fact1365 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact1540 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h3290 : Nonempty (sp52) := condition1523
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1541 : ¬(Finite (sp27)) :=
  propLogic20 _ _ fact1367 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact1542 : ¬(Countable (sp27)) :=
  propLogic20 _ _ fact1368 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact1543 : FirstCountableTopology (sp27) :=
  propLogic6 _ _ fact1369 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact1544 : ¬(SecondCountableTopology (sp27)) :=
  propLogic20 _ _ fact1370 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact1545 : BaireSpace (sp27) :=
  propLogic6 _ _ fact1371 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact1546 : T0Space (sp27) :=
  propLogic6 _ _ fact1372 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact1547 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic41 _ _ fact638 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1548 : ¬(T1Space (sp7)) :=
  propLogic1 _ _ fact1547 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp7)))
private theorem fact1549 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic41 _ _ fact644 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1550 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic3 _ _ fact1549 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp7)))
private theorem fact1551 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp25)))
private theorem fact1552 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp25)) :=
  have _h3317 : Nonempty (sp46) := condition639
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp46)))
private theorem fact1553 : ¬(TopologyByExample.ArcConnectedSpace (sp7)) :=
  propLogic26 _ _ fact1552 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp25)))
private theorem fact1554 : ¬(T2Space (sp7)) :=
  propLogic34 _ _ _ fact1551 fact1553 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp7)))
private theorem fact1555 : TopologyByExample.DSpace (sp7) :=
  propLogic42 _ _ fact643 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1556 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic41 _ _ fact645 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1557 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic26 _ _ fact646 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1558 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic97 _ _ _ fact647 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1559 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic41 _ _ fact648 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1560 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic41 _ _ fact649 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1561 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic41 _ _ fact650 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1562 : CompactSpace (sp7) :=
  propLogic42 _ _ fact651 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1563 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic41 _ _ fact652 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1564 : ¬(PrespectralSpace (sp7)) :=
  propLogic41 _ _ fact653 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1565 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic42 _ _ fact654 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1566 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic41 _ _ fact655 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1567 : PreconnectedSpace (sp7) :=
  propLogic5 _ _ fact1551 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact1568 : ¬(SecondCountableTopology (sp7)) :=
  propLogic41 _ _ fact660 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1569 : ¬(IndiscreteTopology (sp7)) :=
  propLogic3 _ _ fact1568 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp7)))
private theorem fact1570 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic32 _ _ _ fact1567 fact1569 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp7)))
private theorem fact1571 : ¬(Finite (sp7)) :=
  propLogic41 _ _ fact657 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1572 : ¬(Countable (sp7)) :=
  propLogic41 _ _ fact658 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1573 : FirstCountableTopology (sp7) :=
  propLogic42 _ _ fact659 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1574 : BaireSpace (sp7) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1575 : T0Space (sp7) :=
  propLogic42 _ _ fact662 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1576 : TopologyByExample.TDSpace (sp26) :=
  propLogic42 _ _ fact663 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact1577 : TopologyByExample.PathPreconnectedSpace (sp26) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp51)))
private theorem fact1578 : PreconnectedSpace (sp26) :=
  propLogic5 _ _ fact1577 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp26)))
private theorem fact1579 : TopologyByExample.HasIsolatedPoint (sp26) :=
  propLogic21 _ («conditional_rule.closed-extension-isolated-point» (X := (sp51)))
private theorem fact1580 : PreconnectedSpace (sp51) :=
  propLogic21 _ («conditional_rule.open-extension-connected» (X := (sp68)))
private theorem fact1581 : ¬(TotallyDisconnectedSpace (sp68)) :=
  propLogic18 _ _ _ Shared01.fact147 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1582 : ¬(TopologyByExample.HasDispersionPoint (sp51)) :=
  propLogic114 _ _ fact1581 («conditional_rule.open-extension-dispersion-point» (X := (sp68)))
private theorem fact1583 : ¬(CompletelyNormalSpace (sp68)) :=
  propLogic18 _ _ _ Shared01.fact132 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1584 : ¬(CompletelyNormalSpace (sp51)) :=
  propLogic20 _ _ fact1583 («conditional_rule.open-extension-completely-normal» (X := (sp68)))
private theorem fact1585 : ¬(TopologyByExample.BiconnectedSpace (sp51)) :=
  propLogic116 _ _ _ _ fact665 fact1582 fact1584 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp51)) (h1 := h1) (h3 := h3))
private theorem fact1586 : ¬(TopologyByExample.BiconnectedSpace (sp26)) :=
  propLogic117 _ _ _ fact1580 fact1585 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp51)))
private theorem fact1587 : ¬(Subsingleton (sp26)) :=
  propLogic1 _ _ fact1586 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp26)))
private theorem fact1588 : ¬(T1Space (sp26)) :=
  propLogic43 _ _ _ _ fact1578 fact1579 fact1587 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp26)))
private theorem fact1589 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic41 _ _ fact669 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1590 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic3 _ _ fact1589 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp26)))
private theorem fact1591 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp51)) :=
  have _h3396 : Nonempty (sp68) := condition664
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1592 : ¬(TopologyByExample.ArcConnectedSpace (sp26)) :=
  propLogic26 _ _ fact1591 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp51)))
private theorem fact1593 : ¬(T2Space (sp26)) :=
  propLogic34 _ _ _ fact1577 fact1592 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp26)))
private theorem fact1594 : TopologyByExample.DSpace (sp26) :=
  propLogic42 _ _ fact668 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1595 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic41 _ _ fact670 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1596 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic26 _ _ fact671 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1597 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic97 _ _ _ fact672 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1598 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic41 _ _ fact673 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1599 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic41 _ _ fact674 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1600 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic41 _ _ fact675 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1601 : CompactSpace (sp26) :=
  propLogic42 _ _ fact676 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1602 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic41 _ _ fact677 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1603 : ¬(PrespectralSpace (sp26)) :=
  propLogic41 _ _ fact678 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1604 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic42 _ _ fact679 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1605 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic41 _ _ fact680 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1606 : ¬(SecondCountableTopology (sp26)) :=
  propLogic41 _ _ fact685 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1607 : ¬(IndiscreteTopology (sp26)) :=
  propLogic3 _ _ fact1606 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp26)))
private theorem fact1608 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic32 _ _ _ fact1578 fact1607 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp26)))
private theorem fact1609 : ¬(Finite (sp26)) :=
  propLogic41 _ _ fact682 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1610 : ¬(Countable (sp26)) :=
  propLogic41 _ _ fact683 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1611 : FirstCountableTopology (sp26) :=
  propLogic42 _ _ fact684 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1612 : BaireSpace (sp26) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1613 : T0Space (sp26) :=
  propLogic42 _ _ fact687 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1614 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic20 _ _ fact1421 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1615 : Nonempty (sp62) := by
  have h3444 : Nonempty TopologyByExample.HalfDisc := condition178
  let : Nonempty TopologyByExample.HalfDisc := h3444
  have h3443 : Nonempty (sp62) := inferInstance
  exact h3443
private theorem fact1616 : ¬(T1Space (sp39)) :=
  have _h3445 : Nonempty (sp62) := condition1615
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact1617 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h3448 : Nonempty (sp62) := condition1615
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact1618 : ¬(T2Space (sp39)) :=
  have _h3451 : Nonempty (sp62) := condition1615
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact1619 : TopologyByExample.DSpace (sp39) :=
  propLogic6 _ _ fact1425 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact1620 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic6 _ _ fact1426 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact1621 : TopologyByExample.SoberSpace (sp39) :=
  propLogic6 _ _ fact1427 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact1622 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic20 _ _ fact1428 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact1623 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic20 _ _ fact1429 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact1624 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic20 _ _ fact1430 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact1625 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic20 _ _ fact1431 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact1626 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic20 _ _ fact1432 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact1627 : CompactSpace (sp39) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact1628 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic20 _ _ fact1434 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact1629 : ¬(PrespectralSpace (sp39)) :=
  propLogic20 _ _ fact1435 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact1630 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic6 _ _ fact1436 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact1631 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic20 _ _ fact1437 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact1632 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h3480 : Nonempty (sp62) := condition1615
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact1633 : ¬(Finite (sp39)) :=
  propLogic20 _ _ fact1439 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact1634 : ¬(Countable (sp39)) :=
  propLogic20 _ _ fact1440 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact1635 : FirstCountableTopology (sp39) :=
  propLogic6 _ _ fact1441 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact1636 : ¬(SecondCountableTopology (sp39)) :=
  propLogic20 _ _ fact1442 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact1637 : BaireSpace (sp39) :=
  propLogic6 _ _ fact1443 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact1638 : T0Space (sp39) :=
  propLogic6 _ _ fact1444 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact1639 : TopologyByExample.TDSpace (sp66) :=
  propLogic6 _ _ fact98 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1640 : ¬(T1Space (sp66)) :=
  have _h3497 : Nonempty TopologyByExample.HalfDisc := condition178
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1641 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h3500 : Nonempty TopologyByExample.HalfDisc := condition178
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1642 : ¬(T2Space (sp66)) :=
  have _h3503 : Nonempty TopologyByExample.HalfDisc := condition178
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1643 : TopologyByExample.DSpace (sp66) :=
  propLogic6 _ _ fact169 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1644 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic6 _ _ fact972 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1645 : TopologyByExample.SoberSpace (sp66) :=
  propLogic6 _ _ fact113 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1646 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic20 _ _ fact91 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact1647 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic20 _ _ fact99 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1648 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic20 _ _ fact107 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1649 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic20 _ _ fact111 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1650 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic20 _ _ fact114 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1651 : CompactSpace (sp66) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1652 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic20 _ _ fact110 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1653 : ¬(PrespectralSpace (sp66)) :=
  propLogic20 _ _ fact106 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1654 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic6 _ _ fact483 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1655 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic20 _ _ fact122 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1656 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h3532 : Nonempty TopologyByExample.HalfDisc := condition178
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1657 : ¬(Finite (sp66)) :=
  propLogic20 _ _ fact125 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1658 : ¬(Countable (sp66)) :=
  propLogic20 _ _ fact129 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1659 : FirstCountableTopology (sp66) :=
  propLogic6 _ _ fact131 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1660 : ¬(SecondCountableTopology (sp66)) :=
  propLogic20 _ _ fact136 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1661 : BaireSpace (sp66) :=
  propLogic6 _ _ fact916 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1662 : T0Space (sp66) :=
  propLogic6 _ _ fact139 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1663 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic41 _ _ fact688 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1664 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic41 _ _ fact694 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1665 : ¬(T1Space (sp13)) :=
  propLogic1 _ _ fact1664 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp13)))
private theorem fact1666 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic41 _ _ fact695 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1667 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic3 _ _ fact1666 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp13)))
private theorem fact1668 : TopologyByExample.PathPreconnectedSpace (sp13) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1669 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have _h3561 : Nonempty (sp61) := condition690
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp61)))
private theorem fact1670 : ¬(TopologyByExample.ArcConnectedSpace (sp13)) :=
  propLogic26 _ _ fact1669 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1671 : ¬(T2Space (sp13)) :=
  propLogic34 _ _ _ fact1668 fact1670 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp13)))
private theorem fact1672 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic41 _ _ fact696 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1673 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic26 _ _ fact697 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1674 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic97 _ _ _ fact698 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1675 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic41 _ _ fact699 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1676 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic41 _ _ fact700 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1677 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic42 _ _ fact701 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1678 : CompactSpace (sp13) :=
  propLogic42 _ _ fact702 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1679 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic41 _ _ fact703 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1680 : ¬(PrespectralSpace (sp13)) :=
  propLogic41 _ _ fact704 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1681 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic42 _ _ fact705 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1682 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic41 _ _ fact706 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1683 : PreconnectedSpace (sp13) :=
  propLogic5 _ _ fact1668 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp13)))
private theorem fact1684 : ¬(SecondCountableTopology (sp13)) :=
  propLogic41 _ _ fact711 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1685 : ¬(IndiscreteTopology (sp13)) :=
  propLogic3 _ _ fact1684 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp13)))
private theorem fact1686 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic32 _ _ _ fact1683 fact1685 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp13)))
private theorem fact1687 : ¬(Finite (sp13)) :=
  propLogic41 _ _ fact708 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1688 : ¬(Countable (sp13)) :=
  propLogic41 _ _ fact709 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1689 : FirstCountableTopology (sp13) :=
  propLogic42 _ _ fact710 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1690 : BaireSpace (sp13) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1691 : T0Space (sp13) :=
  propLogic42 _ _ fact713 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1692 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic20 _ _ fact714 («conditional_rule.closed-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1693 : Nonempty (sp44) := by
  have h3609 : Nonempty TopologyByExample.Helly.Space := condition386
  let : Nonempty TopologyByExample.Helly.Space := h3609
  have h3608 : Nonempty (sp44) := inferInstance
  exact h3608
private theorem fact1694 : ¬(T1Space (sp20)) :=
  have _h3610 : Nonempty (sp44) := condition1693
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1695 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3613 : Nonempty (sp44) := condition1693
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1696 : ¬(T2Space (sp20)) :=
  have _h3616 : Nonempty (sp44) := condition1693
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1697 : TopologyByExample.DSpace (sp20) :=
  propLogic6 _ _ fact718 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1698 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic20 _ _ fact719 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1699 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic20 _ _ fact720 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1700 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic19 _ _ fact721 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1701 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic29 _ _ _ fact722 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1702 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic20 _ _ fact723 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1703 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic20 _ _ fact724 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1704 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic6 _ _ fact725 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1705 : CompactSpace (sp20) :=
  propLogic6 _ _ fact726 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1706 : LocallyCompactSpace (sp20) :=
  propLogic6 _ _ fact727 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1707 : ¬(PrespectralSpace (sp20)) :=
  propLogic20 _ _ fact728 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1708 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic6 _ _ fact730 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1709 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic20 _ _ fact731 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1710 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3645 : Nonempty (sp44) := condition1693
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1711 : ¬(Finite (sp20)) :=
  propLogic20 _ _ fact733 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1712 : ¬(Countable (sp20)) :=
  propLogic20 _ _ fact734 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1713 : FirstCountableTopology (sp20) :=
  propLogic6 _ _ fact735 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1714 : ¬(SecondCountableTopology (sp20)) :=
  propLogic20 _ _ fact736 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1715 : BaireSpace (sp20) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1716 : T0Space (sp20) :=
  propLogic6 _ _ fact738 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1717 : TopologyByExample.TDSpace (sp47) :=
  propLogic6 _ _ fact739 («conditional_rule.closed-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1718 : Nonempty (sp67) := by
  have h3663 : Nonempty TopologyByExample.Helly.Space := condition386
  let : Nonempty TopologyByExample.Helly.Space := h3663
  have h3662 : Nonempty (sp67) := inferInstance
  exact h3662
private theorem fact1719 : ¬(T1Space (sp47)) :=
  have _h3664 : Nonempty (sp67) := condition1718
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1720 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h3667 : Nonempty (sp67) := condition1718
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1721 : ¬(T2Space (sp47)) :=
  have _h3670 : Nonempty (sp67) := condition1718
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1722 : TopologyByExample.DSpace (sp47) :=
  propLogic6 _ _ fact743 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1723 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic20 _ _ fact744 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1724 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic20 _ _ fact745 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1725 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic19 _ _ fact746 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1726 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic29 _ _ _ fact747 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1727 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic20 _ _ fact748 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1728 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic20 _ _ fact749 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1729 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic6 _ _ fact750 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1730 : CompactSpace (sp47) :=
  propLogic6 _ _ fact751 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1731 : LocallyCompactSpace (sp47) :=
  propLogic6 _ _ fact752 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1732 : ¬(PrespectralSpace (sp47)) :=
  propLogic20 _ _ fact753 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1733 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic6 _ _ fact754 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1734 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic20 _ _ fact755 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1735 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h3699 : Nonempty (sp67) := condition1718
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1736 : ¬(Finite (sp47)) :=
  propLogic20 _ _ fact757 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1737 : ¬(Countable (sp47)) :=
  propLogic20 _ _ fact758 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1738 : FirstCountableTopology (sp47) :=
  propLogic6 _ _ fact759 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1739 : ¬(SecondCountableTopology (sp47)) :=
  propLogic20 _ _ fact760 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1740 : BaireSpace (sp47) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1741 : T0Space (sp47) :=
  propLogic6 _ _ fact762 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1742 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic25 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1743 : ¬(T1Space (sp59)) :=
  propLogic25 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1744 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic25 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1745 : ¬(T2Space (sp59)) :=
  propLogic25 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1746 : TopologyByExample.DSpace (sp59) :=
  propLogic62 _ _ _ fact358 Shared03.fact500 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1747 : TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact378 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Helly.Space)))
private theorem fact1748 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic62 _ _ _ fact1747 Shared03.fact502 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1749 : TopologyByExample.SoberSpace (sp59) :=
  propLogic62 _ _ _ fact433 Shared03.fact501 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1750 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic17 _ _ _ fact420 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1751 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic17 _ _ _ fact422 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1752 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic17 _ _ _ fact425 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1753 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic17 _ _ _ fact424 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1754 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic62 _ _ _ fact371 Shared03.fact131 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1755 : CompactSpace (sp59) :=
  propLogic62 _ _ _ fact367 Shared03.fact508 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1756 : LocallyCompactSpace (sp59) :=
  propLogic62 _ _ _ fact370 Shared03.fact130 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1757 : ¬(PrespectralSpace (sp59)) :=
  propLogic17 _ _ _ fact385 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1758 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic62 _ _ _ fact729 Shared02.fact61 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1759 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic17 _ _ _ fact434 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1760 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic17 _ _ _ fact384 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1761 : ¬(Finite (sp59)) :=
  propLogic17 _ _ _ fact437 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1762 : ¬(Countable (sp59)) :=
  propLogic17 _ _ _ fact418 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1763 : FirstCountableTopology (sp59) :=
  propLogic62 _ _ _ fact397 Shared03.fact516 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1764 : ¬(SecondCountableTopology (sp59)) :=
  propLogic17 _ _ _ fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1765 : BaireSpace (sp59) :=
  propLogic62 _ _ _ fact1309 Shared00.fact288 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1766 : T0Space (sp59) :=
  propLogic62 _ _ _ fact405 Shared03.fact98 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1767 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic41 _ _ Shared03.fact770 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1768 : ¬(T1Space (sp58)) :=
  have _h3766 : Nonempty TopologyByExample.HofmannLawsonSpace := condition764
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1769 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h3769 : Nonempty TopologyByExample.HofmannLawsonSpace := condition764
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1770 : ¬(T2Space (sp58)) :=
  have _h3772 : Nonempty TopologyByExample.HofmannLawsonSpace := condition764
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1771 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic41 _ _ Shared03.fact759 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1772 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic41 _ _ Shared03.fact776 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1773 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic41 _ _ Shared03.fact768 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1774 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic26 _ _ Shared01.fact317 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1775 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic97 _ _ _ Shared01.fact332 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1776 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic41 _ _ Shared01.fact320 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1777 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic41 _ _ Shared01.fact319 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1778 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic42 _ _ Shared03.fact757 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1779 : ¬(CompactSpace (sp58)) :=
  propLogic41 _ _ Shared01.fact323 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1780 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic41 _ _ Shared03.fact766 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1781 : ¬(PrespectralSpace (sp58)) :=
  propLogic41 _ _ Shared01.fact324 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1782 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic42 _ _ Shared01.fact322 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1783 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic41 _ _ Shared01.fact331 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1784 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h3801 : Nonempty TopologyByExample.HofmannLawsonSpace := condition764
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1785 : ¬(Finite (sp58)) :=
  propLogic41 _ _ Shared01.fact327 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1786 : ¬(Countable (sp58)) :=
  propLogic41 _ _ Shared01.fact316 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1787 : FirstCountableTopology (sp58) :=
  propLogic42 _ _ Shared03.fact764 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1788 : SecondCountableTopology (sp58) :=
  propLogic42 _ _ Shared03.fact763 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1789 : BaireSpace (sp58) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1790 : T0Space (sp58) :=
  propLogic42 _ _ Shared03.fact774 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1791 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic41 _ _ fact763 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact1792 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic41 _ _ fact768 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1793 : ¬(T1Space (sp30)) :=
  propLogic1 _ _ fact1792 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp30)))
private theorem fact1794 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic41 _ _ fact769 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1795 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic3 _ _ fact1794 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp30)))
private theorem fact1796 : TopologyByExample.PathPreconnectedSpace (sp30) :=
  propLogic21 _ («conditional_rule.closed-extension-path-connected» (X := (sp60)))
private theorem fact1797 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp60)) :=
  have _h3830 : Nonempty TopologyByExample.HofmannLawsonSpace := condition764
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1798 : ¬(TopologyByExample.ArcConnectedSpace (sp30)) :=
  propLogic26 _ _ fact1797 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp60)))
private theorem fact1799 : ¬(T2Space (sp30)) :=
  propLogic34 _ _ _ fact1796 fact1798 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp30)))
private theorem fact1800 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic41 _ _ fact770 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1801 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic26 _ _ fact771 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1802 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic97 _ _ _ fact772 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1803 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic41 _ _ fact773 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1804 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic41 _ _ fact774 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1805 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic42 _ _ fact775 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1806 : CompactSpace (sp30) :=
  propLogic42 _ _ fact776 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1807 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic41 _ _ fact777 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1808 : ¬(PrespectralSpace (sp30)) :=
  propLogic41 _ _ fact778 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1809 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic42 _ _ fact779 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1810 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic41 _ _ fact780 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1811 : PreconnectedSpace (sp30) :=
  propLogic5 _ _ fact1796 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp30)))
private theorem fact1812 : ¬(IndiscreteTopology (sp30)) :=
  propLogic3 _ _ fact1810 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp30)))
private theorem fact1813 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic32 _ _ _ fact1811 fact1812 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp30)))
private theorem fact1814 : ¬(Finite (sp30)) :=
  propLogic41 _ _ fact782 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1815 : ¬(Countable (sp30)) :=
  propLogic41 _ _ fact783 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1816 : FirstCountableTopology (sp30) :=
  propLogic42 _ _ fact784 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1817 : SecondCountableTopology (sp30) :=
  propLogic42 _ _ fact785 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1818 : BaireSpace (sp30) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1819 : T0Space (sp30) :=
  propLogic42 _ _ fact787 («conditional_rule.closed-extension-t0» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1820 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h3877 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h3878 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3877
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h3878
  have h3876 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3877
    let h_nonempty := h3878
    exact (inferInstance))
  exact h3876
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1821 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h3880 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h3880
private theorem fact1822 : ¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3879 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1820
  have _h3881 : Nonempty TopologyByExample.TwoLimitSequence := condition1821
  propLogic17 _ _ _ Shared03.fact91 («conditional_rule.product-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1823 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := by
  have h3884 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1820
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3884
  have h3885 : Nonempty TopologyByExample.TwoLimitSequence := condition1821
  let : Nonempty TopologyByExample.TwoLimitSequence := h3885
  have h3883 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := inferInstance
  exact h3883
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1824 : Nonempty TopologyByExample.Gao.Space := by
  have h3887 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h3887
private theorem fact1825 : ¬(TopologyByExample.TDSpace (sp29)) :=
  have _h3886 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h3888 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic17 _ _ _ fact1822 («conditional_rule.product-t-d» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1826 : Countable TopologyByExample.Gao.Space := inferInstance
private theorem fact1827 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
private theorem fact1828 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1827 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1829 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic32 _ _ _ fact1826 fact1828 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1830 : ¬(T1Space (sp29)) :=
  have _h3895 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h3896 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic25 _ _ _ fact1829 («conditional_rule.product-t1» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1831 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1832 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
private theorem fact1833 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h3902 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic3 _ _ fact1832 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
private theorem fact1834 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Gao.Space) :=
  propLogic45 _ _ _ fact1831 fact1833 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem fact1835 : ¬(TopologyByExample.KCSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1834 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1836 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3906 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h3907 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic84 _ _ _ fact1835 («conditional_rule.product-kc-space-factors» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1837 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact1826 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1838 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic45 _ _ _ fact1837 fact1828 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1839 : ¬(T2Space (sp29)) :=
  have _h3914 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h3915 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic25 _ _ _ fact1838 («conditional_rule.product-t2» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1840 : ¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3919 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1820
  have _h3920 : Nonempty TopologyByExample.TwoLimitSequence := condition1821
  propLogic17 _ _ _ Shared03.fact73 («conditional_rule.product-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1841 : ¬(TopologyByExample.DSpace (sp29)) :=
  have _h3922 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h3923 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic17 _ _ _ fact1840 («conditional_rule.product-d-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1842 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  have _h3926 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h3927 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic56 _ _ _ _ _ fact1834 («conditional_rule.product-well-filtered-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1843 : ¬(TopologyByExample.SoberSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1834 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1844 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  have _h3932 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h3933 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic25 _ _ _ fact1843 («conditional_rule.product-sober» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1845 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
private theorem fact1846 : ¬(AlexandrovDiscrete TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1845 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1847 : ¬(AlexandrovDiscrete (sp29)) :=
  have _h3938 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h3939 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic25 _ _ _ fact1846 («conditional_rule.product-alexandrov» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1848 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3943 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1820
  have _h3944 : Nonempty TopologyByExample.TwoLimitSequence := condition1821
  propLogic56 _ _ _ _ _ Shared03.fact981 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1849 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  have _h3946 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h3947 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic28 _ _ _ _ _ fact1848 («conditional_rule.product-scott-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1850 : ¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3951 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1820
  have _h3952 : Nonempty TopologyByExample.TwoLimitSequence := condition1821
  propLogic17 _ _ _ Shared03.fact57 («conditional_rule.product-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1851 : ¬(TopologyByExample.BSpace (sp29)) :=
  have _h3954 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h3955 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic17 _ _ _ fact1850 («conditional_rule.product-b-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1852 : ¬(TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3959 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1820
  have _h3960 : Nonempty TopologyByExample.TwoLimitSequence := condition1821
  propLogic25 _ _ _ Shared03.fact954 («conditional_rule.product-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1853 : ¬(TopologyByExample.CSpace (sp29)) :=
  have _h3962 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h3963 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic17 _ _ _ fact1852 («conditional_rule.product-c-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1854 : TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared03.fact69 Shared03.fact967 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1855 : TopologyByExample.CoreCompactSpace TopologyByExample.Gao.Space :=
  propLogic5 _ _ fact1831 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1856 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic9 _ _ _ fact1854 fact1855 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1857 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1827 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1858 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1857 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1859 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1858 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1860 : ¬(CompactSpace (sp29)) :=
  have _h3978 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h3979 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic25 _ _ _ fact1859 («conditional_rule.product-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1861 : LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared03.fact68 Shared03.fact966 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1862 : LocallyCompactSpace (sp29) :=
  propLogic9 _ _ _ fact1861 fact1831 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1863 : ¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3987 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1820
  have _h3988 : Nonempty TopologyByExample.TwoLimitSequence := condition1821
  propLogic17 _ _ _ Shared03.fact56 («conditional_rule.product-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1864 : ¬(PrespectralSpace (sp29)) :=
  have _h3990 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h3991 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic17 _ _ _ fact1863 («conditional_rule.product-compact-open-basis» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1865 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3995 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1820
  have _h3996 : Nonempty TopologyByExample.TwoLimitSequence := condition1821
  propLogic63 _ _ _ _ _ Shared03.fact791 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1866 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  have _h3998 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h3999 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic58 _ _ _ _ _ fact1865 («conditional_rule.product-coherent-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1867 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1859 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1868 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  have _h4004 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h4005 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic25 _ _ _ fact1867 («conditional_rule.product-noetherian» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1869 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1870 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact1869 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1871 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic32 _ _ _ fact1870 fact1845 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1872 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h4012 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h4013 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic25 _ _ _ fact1871 («conditional_rule.product-zero-dimensional» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1873 : ¬(Finite TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1846 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Gao.Space)))
private theorem fact1874 : ¬(Finite (sp29)) :=
  have _h4018 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h4019 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic25 _ _ _ fact1873 («conditional_rule.product-finite» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1875 : Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared03.fact71 Shared03.fact795 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1876 : Countable (sp29) :=
  propLogic9 _ _ _ fact1875 fact1826 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1877 : FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared03.fact80 Shared03.fact975 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1878 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
private theorem fact1879 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic5 _ _ fact1878 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
private theorem fact1880 : FirstCountableTopology (sp29) :=
  propLogic9 _ _ _ fact1877 fact1879 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1881 : SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared03.fact79 Shared03.fact793 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1882 : SecondCountableTopology (sp29) :=
  propLogic9 _ _ _ fact1881 fact1878 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1883 : ¬(BaireSpace (sp29)) :=
  have _h4036 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1823
  have _h4037 : Nonempty TopologyByExample.Gao.Space := condition1824
  propLogic49 _ _ _ _ _ _ _ fact1833 («conditional_rule.product-baire-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1884 : T0Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared03.fact75 Shared03.fact810 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1885 : T0Space TopologyByExample.Gao.Space := inferInstance
private theorem fact1886 : T0Space (sp29) :=
  propLogic9 _ _ _ fact1884 fact1885 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
-- 00001100000000000000000: sum(free-ultrafilter-topology, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨Shared01.fact1037, fact0, fact1, fact2, Shared01.fact1019, Shared01.fact1044, Shared01.fact1035, Shared01.fact988, Shared01.fact1031, Shared01.fact992, Shared01.fact1004, Shared01.fact1013, fact3, Shared01.fact1026, Shared01.fact1008, Shared01.fact1006, Shared01.fact1028, fact4, Shared01.fact1021, Shared01.fact1015, Shared01.fact1025, Shared01.fact1033, Shared01.fact1003⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (48 : Nat).testBit i.val) :=
  Core.mk_realises 48 (dec_false Shared01.fact1037) (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_true Shared01.fact1019) (dec_true Shared01.fact1044) (dec_false Shared01.fact1035) (dec_false Shared01.fact988) (dec_false Shared01.fact1031) (dec_false Shared01.fact992) (dec_false Shared01.fact1004) (dec_false Shared01.fact1013) (dec_false fact3) (dec_false Shared01.fact1026) (dec_false Shared01.fact1008) (dec_false Shared01.fact1006) (dec_false Shared01.fact1028) (dec_false fact4) (dec_false Shared01.fact1021) (dec_false Shared01.fact1015) (dec_false Shared01.fact1025) (dec_false Shared01.fact1033) (dec_false Shared01.fact1003)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (48 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, Shared01.fact1040, realises5⟩
-- 11001100000000000000000: sum(telophase, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (51 : Nat).testBit i.val) :=
  Core.mk_realises 51 (dec_true fact5) (dec_true fact6) (dec_false fact7) (dec_false fact8) (dec_true fact9) (dec_true fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (51 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact28, realises7⟩
-- 10001100000010000000000: open-extension(sum(telophase, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact29, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4145 : Nat).testBit i.val) :=
  Core.mk_realises 4145 (dec_true fact29) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_true fact35) (dec_true fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact54, realises20⟩
-- 11001100000000000001000: sum(two-limit-sequence, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524339 : Nat).testBit i.val) :=
  Core.mk_realises 524339 (dec_true fact55) (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_true fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_true fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524339 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact78, realises138⟩
-- 00000000000000000000100: sum(half-disc, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact92, fact100, fact108, fact112, fact115, fact118, fact119, fact120, fact121, fact123, fact124, fact126, fact130, fact132, fact137, fact138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  Core.mk_realises 1048576 (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact92) (dec_false fact100) (dec_false fact108) (dec_false fact112) (dec_false fact115) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact123) (dec_false fact124) (dec_false fact126) (dec_false fact130) (dec_true fact132) (dec_false fact137) (dec_false fact138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact140, realises211⟩
-- 10000000000000000000100: sum(half-disc, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  Core.mk_realises 1048577 (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact164, realises212⟩
-- 00001000000000000000100: sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact165, fact166, fact167, fact168, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact181, fact183, fact185, fact187, fact189, fact191, fact192, fact193, fact195, fact197, fact199, fact200⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  Core.mk_realises 1048592 (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact181) (dec_false fact183) (dec_false fact185) (dec_false fact187) (dec_false fact189) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact195) (dec_true fact197) (dec_false fact199) (dec_false fact200)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact202, realises213⟩
-- 10001000000000000000100: sum(half-disc, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  Core.mk_realises 1048593 (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact226, realises214⟩
-- 11001000000000000000100: sum(half-disc, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  Core.mk_realises 1048595 (dec_true fact227) (dec_true fact228) (dec_false fact229) (dec_false fact230) (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_false fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact250, realises215⟩
-- 00000000000010000000100: open-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact251, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  Core.mk_realises 1052672 (dec_false fact251) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact275, realises220⟩
-- 10000000000010000000100: open-extension(sum(half-disc, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact276, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  Core.mk_realises 1052673 (dec_true fact276) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_false fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact300, realises221⟩
-- 00001000000010000000100: open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact301, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  Core.mk_realises 1052688 (dec_false fact301) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact326, realises222⟩
-- 10001000000010000000100: open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact327, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  Core.mk_realises 1052689 (dec_true fact327) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact351, realises223⟩
-- 00001000000111000000100: sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact352, fact353, fact354, fact355, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact373, fact375, fact377, fact388, fact390, fact392, fact393, fact394, fact396, fact399, fact403, fact404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  Core.mk_realises 1062928 (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_true fact373) (dec_true fact375) (dec_true fact377) (dec_false fact388) (dec_false fact390) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact396) (dec_true fact399) (dec_false fact403) (dec_false fact404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact407, realises237⟩
-- 10001000000111000000100: sum(helly-space, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact421, fact423, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact435, fact436, fact438, fact439, fact440, fact441, fact442⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  Core.mk_realises 1062929 (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_true fact413) (dec_false fact414) (dec_false fact415) (dec_false fact421) (dec_false fact423) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_true fact429) (dec_true fact430) (dec_false fact431) (dec_false fact432) (dec_false fact435) (dec_false fact436) (dec_false fact438) (dec_false fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact443, realises238⟩
-- 11001000000111000000100: sum(helly-space, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  Core.mk_realises 1062931 (dec_true fact444) (dec_true fact445) (dec_false fact446) (dec_false fact447) (dec_true fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true fact455) (dec_true fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_false fact465) (dec_false fact466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact467, realises239⟩
-- 00000000000000010000100: sum(half-disc, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness263 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises263 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  Core.mk_realises 1081344 (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_true fact489) (dec_false fact490) (dec_false fact491)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact492, realises263⟩
-- 10000000000000010000100: sum(half-disc, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness264 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises264 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  Core.mk_realises 1081345 (dec_true fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_true fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_true fact513) (dec_false fact514) (dec_false fact515)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact516, realises264⟩
-- 00001000000000010000100: sum(half-disc, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness265 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises265 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  Core.mk_realises 1081360 (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_true fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_true fact537) (dec_false fact538) (dec_false fact539)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact540, realises265⟩
-- 10001000000000010000100: sum(half-disc, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness266 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises266 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  Core.mk_realises 1081361 (dec_true fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_true fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_true fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_true fact561) (dec_false fact562) (dec_false fact563)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact564, realises266⟩
-- 11001000000000010000100: sum(half-disc, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness267 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises267 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  Core.mk_realises 1081363 (dec_true fact565) (dec_true fact566) (dec_false fact567) (dec_false fact568) (dec_true fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_true fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_true fact585) (dec_false fact586) (dec_false fact587)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, fact588, realises267⟩
-- 00000000000100010000100: sum(long-ray, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness271 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises271 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  Core.mk_realises 1083392 (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_true fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_true fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_true fact609) (dec_false fact610) (dec_false fact611)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow271 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact612, realises271⟩
-- 00000000000010010000100: open-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness272 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact613, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises272 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  Core.mk_realises 1085440 (dec_false fact613) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_true fact626) (dec_false fact627) (dec_false fact628) (dec_true fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_true fact634) (dec_false fact635) (dec_false fact636)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact637, realises272⟩
-- 00001000000010010000100: open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness274 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact638, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises274 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  Core.mk_realises 1085456 (dec_false fact638) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_true fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651) (dec_false fact652) (dec_false fact653) (dec_true fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_true fact659) (dec_false fact660) (dec_false fact661)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact662, realises274⟩
-- 10001000000010010000100: open-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness275 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact663, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises275 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  Core.mk_realises 1085457 (dec_true fact663) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_true fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_true fact676) (dec_false fact677) (dec_false fact678) (dec_true fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_false fact685) (dec_false fact686)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact687, realises275⟩
-- 00000000000110010000100: open-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness278 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact688, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises278 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  Core.mk_realises 1087488 (dec_false fact688) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_true fact701) (dec_true fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_true fact710) (dec_false fact711) (dec_false fact712)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow278 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact713, realises278⟩
-- 00001000000111010000100: sum(helly-space, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness289 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises289 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  Core.mk_realises 1095696 (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_true fact725) (dec_true fact726) (dec_true fact727) (dec_false fact728) (dec_true fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_false fact736) (dec_false fact737)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact738, realises289⟩
-- 11001000000111010000100: sum(helly-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness291 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises291 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  Core.mk_realises 1095699 (dec_true fact739) (dec_true fact740) (dec_false fact741) (dec_false fact742) (dec_true fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_true fact750) (dec_true fact751) (dec_true fact752) (dec_false fact753) (dec_true fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_true fact759) (dec_false fact760) (dec_false fact761)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, fact762, realises291⟩
-- 00000000000100010000110: hofmann-lawson-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness379 : (¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T1Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T2Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(CompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Finite TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Countable TopologyByExample.HofmannLawsonSpace)) ∧ (FirstCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (SecondCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (¬(BaireSpace TopologyByExample.HofmannLawsonSpace)) := ⟨Shared03.fact770, Shared01.fact335, Shared01.fact330, Shared01.fact336, Shared03.fact759, Shared03.fact776, Shared03.fact768, Shared01.fact317, Shared01.fact332, Shared01.fact320, Shared01.fact319, Shared03.fact757, Shared01.fact323, Shared03.fact766, Shared01.fact324, Shared01.fact322, Shared01.fact331, Shared01.fact338, Shared01.fact327, Shared01.fact316, Shared03.fact764, Shared03.fact763, Shared01.fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises379 : Core.studyRow (TopologyByExample.HofmannLawsonSpace) = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  Core.mk_realises 3180544 (dec_false Shared03.fact770) (dec_false Shared01.fact335) (dec_false Shared01.fact330) (dec_false Shared01.fact336) (dec_false Shared03.fact759) (dec_false Shared03.fact776) (dec_false Shared03.fact768) (dec_false Shared01.fact317) (dec_false Shared01.fact332) (dec_false Shared01.fact320) (dec_false Shared01.fact319) (dec_true Shared03.fact757) (dec_false Shared01.fact323) (dec_false Shared03.fact766) (dec_false Shared01.fact324) (dec_true Shared01.fact322) (dec_false Shared01.fact331) (dec_false Shared01.fact338) (dec_false Shared01.fact327) (dec_false Shared01.fact316) (dec_true Shared03.fact764) (dec_true Shared03.fact763) (dec_false Shared01.fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow379 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HofmannLawsonSpace), inferInstance, Shared03.fact774, realises379⟩
-- 00000000000110010000110: open-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness386 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact763, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises386 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  Core.mk_realises 3184640 (dec_false fact763) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_true fact775) (dec_true fact776) (dec_false fact777) (dec_false fact778) (dec_true fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_true fact785) (dec_false fact786)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow386 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact787, realises386⟩
-- 10001110000101000000001: product(gillman-jerison-lambda, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness532 : (TopologyByExample.TDSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact791, fact794, fact795, fact796, fact798, fact801, fact800, fact804, fact806, fact809, fact810, fact813, fact817, fact818, fact825, fact826, fact828, fact829, fact832, fact835, fact836, fact837, fact841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises532 : Core.studyRow ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  Core.mk_realises 4204657 (dec_true fact791) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_true fact798) (dec_true fact801) (dec_true fact800) (dec_false fact804) (dec_false fact806) (dec_false fact809) (dec_false fact810) (dec_true fact813) (dec_false fact817) (dec_true fact818) (dec_false fact825) (dec_false fact826) (dec_false fact828) (dec_false fact829) (dec_false fact832) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_true fact841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow532 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact843, realises532⟩
-- 10001110000101010000001: closed-extension(gillman-jerison-lambda)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness615 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) := ⟨fact844, fact845, fact846, fact847, fact848, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises615 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)) = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  Core.mk_realises 4237425 (dec_true fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_true fact848) (dec_true fact850) (dec_true fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856) (dec_false fact857) (dec_true fact858) (dec_false fact859) (dec_true fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_true fact868)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow615 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)), inferInstance, fact869, realises615⟩
-- 11111110000101010000001: gillman-jerison-lambda
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness616 : (TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda) ∧ (T1Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda) ∧ (T2Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(CompactSpace TopologyByExample.GillmanJerisonLambda)) ∧ (LocallyCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Finite TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Countable TopologyByExample.GillmanJerisonLambda)) ∧ (¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (BaireSpace TopologyByExample.GillmanJerisonLambda) := ⟨fact790, fact789, fact819, fact788, fact797, fact849, fact799, fact803, fact805, fact808, fact807, fact812, fact816, fact811, fact824, fact860, fact827, fact823, fact831, fact834, fact802, fact830, fact840⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises616 : Core.studyRow (TopologyByExample.GillmanJerisonLambda) = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  Core.mk_realises 4237439 (dec_true fact790) (dec_true fact789) (dec_true fact819) (dec_true fact788) (dec_true fact797) (dec_true fact849) (dec_true fact799) (dec_false fact803) (dec_false fact805) (dec_false fact808) (dec_false fact807) (dec_true fact812) (dec_false fact816) (dec_true fact811) (dec_false fact824) (dec_true fact860) (dec_false fact827) (dec_false fact823) (dec_false fact831) (dec_false fact834) (dec_false fact802) (dec_false fact830) (dec_true fact840)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow616 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.GillmanJerisonLambda), inferInstance, fact842, realises616⟩
-- 00000000000000000000101: closed-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness741 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises741 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  Core.mk_realises 5242880 (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact890) (dec_false fact891) (dec_true fact892)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow741 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact893, realises741⟩
-- 10000000000000000000101: sum(half-disc, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness742 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact917⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises742 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  Core.mk_realises 5242881 (dec_true fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_true fact914) (dec_false fact915) (dec_true fact917)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow742 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact918, realises742⟩
-- 00001000000000000000101: closed-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness743 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises743 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  Core.mk_realises 5242896 (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_true fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_true fact939) (dec_false fact940) (dec_true fact941)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow743 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact942, realises743⟩
-- 10001000000000000000101: closed-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness744 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises744 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  Core.mk_realises 5242897 (dec_true fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact963) (dec_false fact964) (dec_true fact965)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow744 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact966, realises744⟩
-- 00001110000000000000101: sum(half-disc, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness745 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact967, fact968, fact969, fact970, fact971, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises745 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  Core.mk_realises 5242992 (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_true fact973) (dec_true fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_true fact988) (dec_false fact989) (dec_true fact990)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow745 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact991, realises745⟩
-- 10001110000000000000101: product(half-disc, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness746 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact992, fact993, fact994, fact995, fact996, fact998, fact997, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises746 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  Core.mk_realises 5242993 (dec_true fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_true fact996) (dec_true fact998) (dec_true fact997) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_true fact1012) (dec_false fact1013) (dec_true fact1014)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow746 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1015, realises746⟩
-- 11001110000000000000101: product(half-disc, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness747 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1016, fact1017, fact1018, fact1019, fact170, fact1021, fact1020, fact1022, fact1023, fact1024, fact1025, fact180, fact182, fact184, fact186, fact188, fact190, fact1026, fact1027, fact194, fact196, fact198, fact1028⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises747 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  Core.mk_realises 5242995 (dec_true fact1016) (dec_true fact1017) (dec_false fact1018) (dec_false fact1019) (dec_true fact170) (dec_true fact1021) (dec_true fact1020) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact180) (dec_false fact182) (dec_false fact184) (dec_false fact186) (dec_false fact188) (dec_false fact190) (dec_false fact1026) (dec_false fact1027) (dec_false fact194) (dec_true fact196) (dec_false fact198) (dec_true fact1028)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow747 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact201, realises747⟩
-- 00000000000010000000101: closed-extension(open-extension(sum(half-disc, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness749 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1029, fact1031, fact1033, fact1037, fact1030, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1032, fact1048, fact1052, fact1053, fact1054, fact1055, fact1050, fact1056⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises749 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  Core.mk_realises 5246976 (dec_false fact1029) (dec_false fact1031) (dec_false fact1033) (dec_false fact1037) (dec_false fact1030) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1032) (dec_false fact1048) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055) (dec_false fact1050) (dec_true fact1056)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow749 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1057, realises749⟩
-- 10000000000010000000101: open-extension(sum(half-disc, product(closed-ray-omega-one, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness750 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1058, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises750 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  Core.mk_realises 5246977 (dec_true fact1058) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_true fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079) (dec_false fact1080) (dec_true fact1081)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow750 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1082, realises750⟩
-- 00001000000010000000101: closed-extension(open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness751 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1083, fact1084, fact1086, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1085, fact1102, fact1106, fact1107, fact1108, fact1109, fact1104, fact1110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises751 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  Core.mk_realises 5246992 (dec_false fact1083) (dec_false fact1084) (dec_false fact1086) (dec_false fact1090) (dec_true fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_true fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1085) (dec_false fact1102) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_true fact1109) (dec_false fact1104) (dec_true fact1110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow751 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1111, realises751⟩
-- 10001000000010000000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness752 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1112, fact1130, fact1132, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1131, fact1147, fact1150, fact1151, fact1152, fact1153, fact1148, fact1154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises752 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  Core.mk_realises 5246993 (dec_true fact1112) (dec_false fact1130) (dec_false fact1132) (dec_false fact1135) (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1131) (dec_false fact1147) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1148) (dec_true fact1154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow752 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1155, realises752⟩
-- 00001110000010000000101: open-extension(sum(half-disc, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness753 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1156, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises753 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  Core.mk_realises 5247088 (dec_false fact1156) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_true fact1161) (dec_true fact1162) (dec_true fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_true fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_true fact1179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow753 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1180, realises753⟩
-- 10001110000010000000101: open-extension(product(half-disc, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness754 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises754 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  Core.mk_realises 5247089 (dec_true fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_true fact1185) (dec_true fact1186) (dec_true fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_true fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_true fact1203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow754 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1204, realises754⟩
-- 00000000000110000000101: closed-extension(open-extension(sum(long-ray, product(telophase, hofmann-lawson-space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness755 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))) := ⟨fact1205, fact1207, fact1209, fact1214, fact1206, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1208, fact1225, fact1229, fact1230, fact1231, fact1232, fact1227, fact1233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises755 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  Core.mk_realises 5249024 (dec_false fact1205) (dec_false fact1207) (dec_false fact1209) (dec_false fact1214) (dec_false fact1206) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_true fact1221) (dec_true fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1208) (dec_false fact1225) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1227) (dec_true fact1233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow755 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))), inferInstance, fact1234, realises755⟩
-- 00001000000111000000101: closed-extension(sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness770 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1235, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises770 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  Core.mk_realises 5257232 (dec_false fact1235) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_true fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_true fact1248) (dec_true fact1249) (dec_true fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257) (dec_false fact1258) (dec_true fact1259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow770 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1260, realises770⟩
-- 10001000000111000000101: closed-extension(sum(helly-space, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness771 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1261, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises771 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  Core.mk_realises 5257233 (dec_true fact1261) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_true fact1274) (dec_true fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_true fact1282) (dec_false fact1283) (dec_true fact1284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow771 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1285, realises771⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1286, fact1287, fact1288, fact1289, fact1290, fact1292, fact1291, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_true fact1290) (dec_true fact1292) (dec_true fact1291) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_true fact1298) (dec_true fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_true fact1306) (dec_false fact1307) (dec_true fact1310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1311, realises773⟩
-- 11001110000111000000101: product(helly-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness774 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1312, fact1313, fact1314, fact1315, fact359, fact1317, fact1316, fact1318, fact1319, fact1320, fact1321, fact372, fact374, fact376, fact387, fact389, fact391, fact1322, fact1323, fact395, fact398, fact402, fact1324⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises774 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  Core.mk_realises 5257331 (dec_true fact1312) (dec_true fact1313) (dec_false fact1314) (dec_false fact1315) (dec_true fact359) (dec_true fact1317) (dec_true fact1316) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact372) (dec_true fact374) (dec_true fact376) (dec_false fact387) (dec_false fact389) (dec_false fact391) (dec_false fact1322) (dec_false fact1323) (dec_false fact395) (dec_true fact398) (dec_false fact402) (dec_true fact1324)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow774 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact406, realises774⟩
-- 00000000000000010000101: closed-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness810 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises810 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  Core.mk_realises 5275648 (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_false fact1346) (dec_true fact1347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow810 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1348, realises810⟩
-- 10000000000000010000101: sum(half-disc, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness811 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises811 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  Core.mk_realises 5275649 (dec_true fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_true fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_true fact1369) (dec_false fact1370) (dec_true fact1371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow811 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1372, realises811⟩
-- 00001000000000010000101: closed-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness812 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises812 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  Core.mk_realises 5275664 (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_true fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_true fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_true fact1393) (dec_false fact1394) (dec_true fact1395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow812 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1396, realises812⟩
-- 10001000000000010000101: closed-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness813 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises813 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  Core.mk_realises 5275665 (dec_true fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_true fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_true fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1417) (dec_false fact1418) (dec_true fact1419)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow813 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1420, realises813⟩
-- 00001110000000010000101: sum(half-disc, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness814 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises814 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  Core.mk_realises 5275760 (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_true fact1425) (dec_true fact1426) (dec_true fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_false fact1442) (dec_true fact1443)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow814 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1444, realises814⟩
-- 10001110000000010000101: closed-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness815 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) := ⟨fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises815 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  Core.mk_realises 5275761 (dec_true fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_true fact1449) (dec_true fact1450) (dec_true fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_true fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_false fact1466) (dec_true fact1467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow815 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)), inferInstance, fact1468, realises815⟩
-- 11111110000000010000101: half-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness816 : (TopologyByExample.TDSpace TopologyByExample.HalfDisc) ∧ (T1Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSpace TopologyByExample.HalfDisc) ∧ (T2Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.DSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.SoberSpace TopologyByExample.HalfDisc) ∧ (¬(AlexandrovDiscrete TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(CompactSpace TopologyByExample.HalfDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(PrespectralSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HalfDisc) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HalfDisc)) ∧ (¬(Finite TopologyByExample.HalfDisc)) ∧ (¬(Countable TopologyByExample.HalfDisc)) ∧ (FirstCountableTopology TopologyByExample.HalfDisc) ∧ (¬(SecondCountableTopology TopologyByExample.HalfDisc)) ∧ (BaireSpace TopologyByExample.HalfDisc) := ⟨fact98, fact97, fact101, fact96, fact169, fact972, fact113, fact91, fact99, fact107, fact111, fact114, fact117, fact110, fact106, fact483, fact122, fact105, fact125, fact129, fact131, fact136, fact916⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises816 : Core.studyRow (TopologyByExample.HalfDisc) = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  Core.mk_realises 5275775 (dec_true fact98) (dec_true fact97) (dec_true fact101) (dec_true fact96) (dec_true fact169) (dec_true fact972) (dec_true fact113) (dec_false fact91) (dec_false fact99) (dec_false fact107) (dec_false fact111) (dec_false fact114) (dec_false fact117) (dec_false fact110) (dec_false fact106) (dec_true fact483) (dec_false fact122) (dec_false fact105) (dec_false fact125) (dec_false fact129) (dec_true fact131) (dec_false fact136) (dec_true fact916)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow816 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HalfDisc), inferInstance, fact139, realises816⟩
-- 00000000000100010000101: closed-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness817 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises817 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  Core.mk_realises 5277696 (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_true fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_true fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_true fact1489) (dec_false fact1490) (dec_true fact1491)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow817 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1492, realises817⟩
-- 00000000000010010000101: closed-extension(open-extension(sum(half-disc, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness818 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1493, fact1495, fact1497, fact1501, fact1494, fact1496, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1516, fact1517, fact1518, fact1519, fact1514, fact1520⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises818 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  Core.mk_realises 5279744 (dec_false fact1493) (dec_false fact1495) (dec_false fact1497) (dec_false fact1501) (dec_false fact1494) (dec_false fact1496) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_true fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_false fact1512) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_true fact1519) (dec_false fact1514) (dec_true fact1520)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow818 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1521, realises818⟩
-- 10000000000010010000101: open-extension(sum(half-disc, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness819 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1522, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises819 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  Core.mk_realises 5279745 (dec_true fact1522) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_true fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_true fact1543) (dec_false fact1544) (dec_true fact1545)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow819 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1546, realises819⟩
-- 00001000000010010000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness820 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1547, fact1548, fact1550, fact1554, fact1555, fact1549, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1570, fact1571, fact1572, fact1573, fact1568, fact1574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises820 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  Core.mk_realises 5279760 (dec_false fact1547) (dec_false fact1548) (dec_false fact1550) (dec_false fact1554) (dec_true fact1555) (dec_false fact1549) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_false fact1563) (dec_false fact1564) (dec_true fact1565) (dec_false fact1566) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true fact1573) (dec_false fact1568) (dec_true fact1574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow820 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1575, realises820⟩
-- 10001000000010010000101: closed-extension(open-extension(sum(half-disc, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness821 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1576, fact1588, fact1590, fact1593, fact1594, fact1589, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1608, fact1609, fact1610, fact1611, fact1606, fact1612⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises821 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  Core.mk_realises 5279761 (dec_true fact1576) (dec_false fact1588) (dec_false fact1590) (dec_false fact1593) (dec_true fact1594) (dec_false fact1589) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_true fact1601) (dec_false fact1602) (dec_false fact1603) (dec_true fact1604) (dec_false fact1605) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_true fact1611) (dec_false fact1606) (dec_true fact1612)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow821 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1613, realises821⟩
-- 00001110000010010000101: open-extension(sum(half-disc, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness822 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1614, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises822 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  Core.mk_realises 5279856 (dec_false fact1614) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_true fact1627) (dec_false fact1628) (dec_false fact1629) (dec_true fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_true fact1635) (dec_false fact1636) (dec_true fact1637)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow822 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1638, realises822⟩
-- 10001110000010010000101: open-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness823 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) := ⟨fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises823 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  Core.mk_realises 5279857 (dec_true fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_true fact1643) (dec_true fact1644) (dec_true fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_true fact1651) (dec_false fact1652) (dec_false fact1653) (dec_true fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_true fact1659) (dec_false fact1660) (dec_true fact1661)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow823 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)), inferInstance, fact1662, realises823⟩
-- 00000000000110010000101: closed-extension(open-extension(sum(long-ray, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness824 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1663, fact1665, fact1667, fact1671, fact1664, fact1666, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1686, fact1687, fact1688, fact1689, fact1684, fact1690⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises824 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  Core.mk_realises 5281792 (dec_false fact1663) (dec_false fact1665) (dec_false fact1667) (dec_false fact1671) (dec_false fact1664) (dec_false fact1666) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_true fact1677) (dec_true fact1678) (dec_false fact1679) (dec_false fact1680) (dec_true fact1681) (dec_false fact1682) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_true fact1689) (dec_false fact1684) (dec_true fact1690)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow824 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1691, realises824⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1692, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1692) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_true fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_true fact1704) (dec_true fact1705) (dec_true fact1706) (dec_false fact1707) (dec_true fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_true fact1713) (dec_false fact1714) (dec_true fact1715)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1716, realises839⟩
-- 10001000000111010000101: closed-extension(sum(helly-space, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness840 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1717, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises840 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  Core.mk_realises 5290001 (dec_true fact1717) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_true fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_true fact1729) (dec_true fact1730) (dec_true fact1731) (dec_false fact1732) (dec_true fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_true fact1738) (dec_false fact1739) (dec_true fact1740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow840 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1741, realises840⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1742, fact1743, fact1744, fact1745, fact1746, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_true fact1746) (dec_true fact1748) (dec_true fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_true fact1754) (dec_true fact1755) (dec_true fact1756) (dec_false fact1757) (dec_true fact1758) (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_true fact1763) (dec_false fact1764) (dec_true fact1765)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1766, realises841⟩
-- 11111110000111010000101: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness843 : (TopologyByExample.TDSpace TopologyByExample.Helly.Space) ∧ (T1Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.Helly.Space) ∧ (T2Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.DSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.Helly.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace TopologyByExample.Helly.Space) ∧ (LocallyCompactSpace TopologyByExample.Helly.Space) ∧ (¬(PrespectralSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (¬(SecondCountableTopology TopologyByExample.Helly.Space)) ∧ (BaireSpace TopologyByExample.Helly.Space) := ⟨fact408, fact357, fact378, fact356, fact358, fact1747, fact433, fact420, fact422, fact425, fact424, fact371, fact367, fact370, fact385, fact729, fact434, fact384, fact437, fact418, fact397, fact401, fact1309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises843 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  Core.mk_realises 5290111 (dec_true fact408) (dec_true fact357) (dec_true fact378) (dec_true fact356) (dec_true fact358) (dec_true fact1747) (dec_true fact433) (dec_false fact420) (dec_false fact422) (dec_false fact425) (dec_false fact424) (dec_true fact371) (dec_true fact367) (dec_true fact370) (dec_false fact385) (dec_true fact729) (dec_false fact434) (dec_false fact384) (dec_false fact437) (dec_false fact418) (dec_true fact397) (dec_false fact401) (dec_true fact1309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow843 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, fact405, realises843⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact1767) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_false fact1777) (dec_true fact1778) (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_true fact1782) (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_true fact1787) (dec_true fact1788) (dec_true fact1789)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact1790, realises958⟩
-- 00000000000110010000111: closed-extension(open-extension(hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness965 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1791, fact1793, fact1795, fact1799, fact1792, fact1794, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises965 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  Core.mk_realises 7378944 (dec_false fact1791) (dec_false fact1793) (dec_false fact1795) (dec_false fact1799) (dec_false fact1792) (dec_false fact1794) (dec_false fact1800) (dec_false fact1801) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_true fact1805) (dec_true fact1806) (dec_false fact1807) (dec_false fact1808) (dec_true fact1809) (dec_false fact1810) (dec_false fact1813) (dec_false fact1814) (dec_false fact1815) (dec_true fact1816) (dec_true fact1817) (dec_true fact1818)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow965 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1819, realises965⟩
-- 00000000000101000001110: product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1123 : (¬(TopologyByExample.TDSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T1Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T2Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(CompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (LocallyCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(PrespectralSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(Finite (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (Countable (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (FirstCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (SecondCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(BaireSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) := ⟨fact1825, fact1830, fact1836, fact1839, fact1841, fact1842, fact1844, fact1847, fact1849, fact1851, fact1853, fact1856, fact1860, fact1862, fact1864, fact1866, fact1868, fact1872, fact1874, fact1876, fact1880, fact1882, fact1883⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1123 : Core.studyRow (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  Core.mk_realises 3680256 (dec_false fact1825) (dec_false fact1830) (dec_false fact1836) (dec_false fact1839) (dec_false fact1841) (dec_false fact1842) (dec_false fact1844) (dec_false fact1847) (dec_false fact1849) (dec_false fact1851) (dec_false fact1853) (dec_true fact1856) (dec_false fact1860) (dec_true fact1862) (dec_false fact1864) (dec_false fact1866) (dec_false fact1868) (dec_false fact1872) (dec_false fact1874) (dec_true fact1876) (dec_true fact1880) (dec_true fact1882) (dec_false fact1883)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)), inferInstance, fact1886, realises1123⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
