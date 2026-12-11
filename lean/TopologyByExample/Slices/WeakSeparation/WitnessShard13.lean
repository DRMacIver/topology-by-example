/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Slices.WeakSeparation.WitnessCore
import TopologyByExample.Slices.WeakSeparation.WitnessShared00
import TopologyByExample.Slices.WeakSeparation.WitnessShared01
import TopologyByExample.Slices.WeakSeparation.WitnessShared02
import TopologyByExample.Slices.WeakSeparation.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphInvariance
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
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
public import TopologyByExample.Theorems.SmallClasses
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
Generated witness proof shard 13 for explicit study spaces.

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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
private noncomputable abbrev sp0 := (TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp1 := (TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp2 := (OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp3 := (TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp4 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp5 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan)
private noncomputable abbrev sp6 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan)
private noncomputable abbrev sp7 := (TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(T1Space (sp3)) :=
  propLogic24 _ _ _ Shared03.fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.SequentialFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.SequentialFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact147 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SequentialFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic24 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-square» (X := (TopologyByExample.SequentialFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact4 : ¬(T2Space (sp3)) :=
  propLogic24 _ _ _ Shared03.fact157 («conditional_rule.sum-t2» (X := (TopologyByExample.SequentialFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact5 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem fact6 : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact7 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact8 : Countable TopologyByExample.SequentialFan := inferInstance
private theorem fact9 : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem fact10 : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogic6 _ _ _ fact7 fact9 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem fact11 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact12 : ¬(CountablyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic2 _ _ _ fact10 fact11 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact13 : ¬(CompactSpace TopologyByExample.SequentialFan) :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact14 : ¬(CompactSpace (sp3)) :=
  propLogic26 _ _ _ fact13 («conditional_rule.sum-compact» (X := (TopologyByExample.SequentialFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact15 : ¬(CountablyCompactSpace (sp3)) :=
  propLogic26 _ _ _ fact12 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.SequentialFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact16 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact137 («conditional_rule.sum-anticompact» (X := (TopologyByExample.SequentialFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact17 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic7 _ _ _ fact10 fact11 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact18 : ¬(LocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact19 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic26 _ _ _ fact18 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SequentialFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact20 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.SequentialFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact21 : FrechetUrysohnSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instFrechetUrysohnSpace
private theorem fact22 : SequentialSpace TopologyByExample.SequentialFan :=
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SequentialFan)))
private theorem fact23 : SequentialSpace (sp3) :=
  propLogic25 _ _ _ fact22 Shared03.fact153 («conditional_rule.sum-sequential» (X := (TopologyByExample.SequentialFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact24 : FrechetUrysohnSpace (sp3) :=
  propLogic25 _ _ _ fact21 Shared03.fact146 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.SequentialFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact25 : ¬(FirstCountableTopology (sp3)) :=
  propLogic26 _ _ _ fact11 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SequentialFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact26 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact155 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.SequentialFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact27 : TopologyByExample.CountablyTightSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.SequentialFan)))
private theorem fact28 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic25 _ _ _ fact27 Shared03.fact142 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.SequentialFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact29 : ¬(T1Space (sp6)) :=
  propLogic26 _ _ _ Shared02.fact158 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact30 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact164 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact31 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact144 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact32 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic26 _ _ _ Shared02.fact145 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact33 : ¬(T2Space (sp6)) :=
  propLogic26 _ _ _ Shared02.fact163 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact34 : ¬(CompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact126 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact35 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact133 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact36 : R0Space TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact37 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem fact38 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact39 : T0Space TopologyByExample.SequentialFan :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact40 : T1Space TopologyByExample.SequentialFan :=
  propLogic55 _ _ _ fact36 fact39 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact41 : ¬(DiscreteTopology TopologyByExample.SequentialFan) :=
  propLogic20 _ _ fact37 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact42 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.SequentialFan) :=
  propLogic7 _ _ _ fact21 fact41 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact43 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.SequentialFan) :=
  propLogic2 _ _ _ fact40 fact42 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact44 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic24 _ _ _ fact43 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact45 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic24 _ _ _ fact18 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact46 : T25Space TopologyByExample.SequentialFan :=
  propLogic10 _ _ _ fact39 fact7 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem fact47 : T2Space TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact48 : TopologyByExample.KCSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.SequentialFan)))
private theorem fact49 : TopologyByExample.CoherentSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.SequentialFan)))
private theorem fact50 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic25 _ _ _ Shared02.fact123 fact49 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact51 : SequentialSpace (sp6) :=
  propLogic25 _ _ _ Shared02.fact152 fact22 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact52 : FrechetUrysohnSpace (sp6) :=
  propLogic25 _ _ _ Shared02.fact140 fact21 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact53 : ¬(FirstCountableTopology (sp6)) :=
  propLogic24 _ _ _ fact11 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact54 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact157 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact55 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic25 _ _ _ Shared02.fact129 fact27 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact56 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
private theorem fact57 : ¬(T1Space TopologyByExample.RealScottSpace) :=
  propLogic3 _ _ fact56 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact58 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.RealScottSpace) :=
  propLogic3 _ _ fact57 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact59 : T0Space TopologyByExample.RealScottSpace := inferInstance
private theorem fact60 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic38 _ _ _ fact59 fact56 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact61 : ¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact62 : ¬(TopologyByExample.KCSquare TopologyByExample.RealScottSpace) :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.RealScottSpace)))
private theorem fact63 : ¬(T2Space TopologyByExample.RealScottSpace) :=
  propLogic3 _ _ fact57 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact64 : ¬(CompactSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_compactSpace
private theorem fact65 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
private theorem fact66 : LindelofSpace TopologyByExample.RealScottSpace :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RealScottSpace)))
private theorem fact67 : ¬(CountablyCompactSpace TopologyByExample.RealScottSpace) :=
  propLogic9 _ _ _ fact66 fact64 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact68 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
private theorem fact69 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact70 : WeaklyLocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic4 _ _ fact69 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact71 : SigmaCompactSpace TopologyByExample.RealScottSpace :=
  propLogic22 _ _ _ fact66 fact70 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact72 : ¬(Countable TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_countable
private theorem fact73 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.RealScottSpace) :=
  propLogic2 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact74 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
private theorem fact75 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact76 : FrechetUrysohnSpace TopologyByExample.RealScottSpace :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RealScottSpace)))
private theorem fact77 : SequentialSpace TopologyByExample.RealScottSpace :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.RealScottSpace)))
private theorem fact78 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealScottSpace) :=
  propLogic3 _ _ fact57 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact79 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RealScottSpace)))
private theorem fact80 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.RealScottSpace :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact81 : TopologyByExample.CountablyTightSpace TopologyByExample.RealScottSpace :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.RealScottSpace)))
private theorem fact82 : ¬(T1Space (sp0)) :=
  propLogic29 _ _ _ Shared02.fact203 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact83 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic29 _ _ _ Shared02.fact205 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact84 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic30 _ _ _ Shared01.fact36 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact85 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic30 _ _ _ Shared01.fact37 («conditional_rule.sum-kc-square» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact86 : ¬(T2Space (sp0)) :=
  propLogic30 _ _ _ Shared01.fact40 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact87 : CompactSpace (sp0) :=
  propLogic31 _ _ _ Shared01.fact29 Shared02.fact180 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact88 : CountablyCompactSpace (sp0) :=
  propLogic31 _ _ _ Shared01.fact31 Shared02.fact193 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact89 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic30 _ _ _ Shared01.fact26 («conditional_rule.sum-anticompact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact90 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic29 _ _ _ Shared02.fact199 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact91 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic30 _ _ _ Shared01.fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact92 : ¬(SequentialSpace (sp0)) :=
  propLogic30 _ _ _ Shared01.fact34 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact93 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic30 _ _ _ Shared01.fact35 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact94 : ¬(FirstCountableTopology (sp0)) :=
  propLogic30 _ _ _ Shared01.fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact95 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic29 _ _ _ Shared02.fact202 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact96 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic30 _ _ _ Shared01.fact30 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact97 : ¬(T1Space (sp4)) :=
  propLogic24 _ _ _ Shared02.fact203 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact98 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic24 _ _ _ Shared02.fact205 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact99 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic24 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact100 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic24 _ _ _ Shared02.fact198 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact101 : ¬(T2Space (sp4)) :=
  propLogic24 _ _ _ Shared02.fact204 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact102 : CompactSpace (sp4) :=
  propLogic25 _ _ _ Shared02.fact234 Shared02.fact180 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact103 : CountablyCompactSpace (sp4) :=
  propLogic25 _ _ _ Shared02.fact235 Shared02.fact193 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact104 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared02.fact184 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact105 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared02.fact199 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact106 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic26 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact107 : SequentialSpace (sp4) :=
  propLogic25 _ _ _ Shared02.fact245 Shared02.fact200 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact108 : FrechetUrysohnSpace (sp4) :=
  propLogic25 _ _ _ Shared02.fact244 Shared02.fact195 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact109 : FirstCountableTopology (sp4) :=
  propLogic25 _ _ _ Shared02.fact243 Shared02.fact194 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact110 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic24 _ _ _ Shared02.fact202 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact111 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic25 _ _ _ Shared02.fact232 Shared02.fact192 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact112 : ¬(T1Space (sp2)) :=
  propLogic29 _ _ _ Shared02.fact203 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact113 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic29 _ _ _ Shared02.fact205 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact114 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic29 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact115 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic29 _ _ _ Shared02.fact198 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact116 : ¬(T2Space (sp2)) :=
  propLogic29 _ _ _ Shared02.fact204 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact117 : CompactSpace (sp2) :=
  propLogic31 _ _ _ Shared03.fact63 Shared02.fact180 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact118 : CountablyCompactSpace (sp2) :=
  propLogic31 _ _ _ Shared03.fact73 Shared02.fact193 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact119 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact68 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact120 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic29 _ _ _ Shared02.fact199 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact121 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic31 _ _ _ Shared03.fact71 Shared02.fact187 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact122 : ¬(SequentialSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact79 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact123 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact80 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact124 : ¬(FirstCountableTopology (sp2)) :=
  propLogic30 _ _ _ Shared03.fact78 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact125 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact95 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact126 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact72 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact127 : ¬(T1Space (sp1)) :=
  propLogic29 _ _ _ Shared02.fact203 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact128 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic29 _ _ _ Shared02.fact205 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact129 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic29 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact130 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic29 _ _ _ Shared02.fact198 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact131 : ¬(T2Space (sp1)) :=
  propLogic29 _ _ _ Shared02.fact204 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact132 : CompactSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact176 Shared02.fact180 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact133 : CountablyCompactSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact181 Shared02.fact193 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact134 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic30 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact135 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic29 _ _ _ Shared02.fact199 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact136 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact174 Shared02.fact187 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact137 : SequentialSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact178 Shared02.fact200 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact138 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic30 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact139 : ¬(FirstCountableTopology (sp1)) :=
  propLogic30 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact140 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic30 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact141 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact179 Shared02.fact192 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact142 : T1Space (sp5) :=
  propLogic25 _ _ _ Shared02.fact247 fact40 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact143 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact144 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact145 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic26 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact146 : ¬(T2Space (sp5)) :=
  propLogic26 _ _ _ Shared02.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact147 : ¬(CompactSpace (sp5)) :=
  propLogic24 _ _ _ fact13 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact148 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic24 _ _ _ fact12 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact149 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic24 _ _ _ fact43 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact150 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic24 _ _ _ fact18 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact151 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact152 : SequentialSpace (sp5) :=
  propLogic25 _ _ _ Shared02.fact245 fact22 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact153 : FrechetUrysohnSpace (sp5) :=
  propLogic25 _ _ _ Shared02.fact244 fact21 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact154 : ¬(FirstCountableTopology (sp5)) :=
  propLogic24 _ _ _ fact11 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact155 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic24 _ _ _ fact42 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact156 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic25 _ _ _ Shared02.fact232 fact27 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SequentialFan)))
private theorem fact157 : T1Space (sp7) :=
  propLogic25 _ _ _ fact40 Shared03.fact21 («conditional_rule.sum-t1» (X := (TopologyByExample.SequentialFan)) (Y := (CofiniteTopology ℕ)))
private theorem fact158 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact39 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.SequentialFan)) (Y := (CofiniteTopology ℕ)))
private theorem fact159 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact23 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SequentialFan)) (Y := (CofiniteTopology ℕ)))
private theorem fact160 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic24 _ _ _ Shared03.fact36 («conditional_rule.sum-kc-square» (X := (TopologyByExample.SequentialFan)) (Y := (CofiniteTopology ℕ)))
private theorem fact161 : ¬(T2Space (sp7)) :=
  propLogic24 _ _ _ Shared03.fact35 («conditional_rule.sum-t2» (X := (TopologyByExample.SequentialFan)) (Y := (CofiniteTopology ℕ)))
private theorem fact162 : ¬(CompactSpace (sp7)) :=
  propLogic26 _ _ _ fact13 («conditional_rule.sum-compact» (X := (TopologyByExample.SequentialFan)) (Y := (CofiniteTopology ℕ)))
private theorem fact163 : ¬(CountablyCompactSpace (sp7)) :=
  propLogic26 _ _ _ fact12 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.SequentialFan)) (Y := (CofiniteTopology ℕ)))
private theorem fact164 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact24 («conditional_rule.sum-anticompact» (X := (TopologyByExample.SequentialFan)) (Y := (CofiniteTopology ℕ)))
private theorem fact165 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic26 _ _ _ fact18 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SequentialFan)) (Y := (CofiniteTopology ℕ)))
private theorem fact166 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic25 _ _ _ fact49 Shared03.fact26 («conditional_rule.sum-coherent» (X := (TopologyByExample.SequentialFan)) (Y := (CofiniteTopology ℕ)))
private theorem fact167 : SequentialSpace (sp7) :=
  propLogic25 _ _ _ fact22 Shared03.fact38 («conditional_rule.sum-sequential» (X := (TopologyByExample.SequentialFan)) (Y := (CofiniteTopology ℕ)))
private theorem fact168 : FrechetUrysohnSpace (sp7) :=
  propLogic25 _ _ _ fact21 Shared03.fact34 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.SequentialFan)) (Y := (CofiniteTopology ℕ)))
private theorem fact169 : ¬(FirstCountableTopology (sp7)) :=
  propLogic26 _ _ _ fact11 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SequentialFan)) (Y := (CofiniteTopology ℕ)))
private theorem fact170 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact40 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.SequentialFan)) (Y := (CofiniteTopology ℕ)))
private theorem fact171 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic25 _ _ _ fact27 Shared03.fact31 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.SequentialFan)) (Y := (CofiniteTopology ℕ)))
private theorem fact172 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.SequentialFan :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.SequentialFan)))
private theorem fact173 : TopologyByExample.KCSquare TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.SequentialFan)))
-- 000000000011001: sum(sequential-fan, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(T1Space ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FrechetUrysohnSpace ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact0, fact1, fact2, fact3, fact4, fact14, fact15, fact16, fact19, fact20, fact23, fact24, fact25, fact26, fact28⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (19456 : Nat).testBit i.val) :=
  Core.mk_realises 19456 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact19) (dec_false fact20) (dec_true fact23) (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_true fact28)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19456 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises3⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.SequentialFan) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 19456 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact23)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact28))
-- 000000000111001: sum(odd-even, sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan))) ∧ (FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan))) := ⟨fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact44, fact45, fact50, fact51, fact52, fact53, fact54, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan)) = (fun i ↦ (19968 : Nat).testBit i.val) :=
  Core.mk_realises 19968 (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact44) (dec_false fact45) (dec_true fact50) (dec_true fact51) (dec_true fact52) (dec_false fact53) (dec_false fact54) (dec_true fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19968 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan)), inferInstance, realises8⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.SequentialFan)), inferInstance, ?_⟩
    exact Core.mk_realises 19968 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact50)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact51)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact55))
-- 000000001111101: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (¬(CountablyCompactSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (SequentialSpace TopologyByExample.RealScottSpace) ∧ (FrechetUrysohnSpace TopologyByExample.RealScottSpace) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.RealScottSpace) := ⟨fact57, fact58, fact61, fact62, fact63, fact64, fact67, fact73, fact69, fact74, fact77, fact76, fact75, fact79, fact81⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (24320 : Nat).testBit i.val) :=
  Core.mk_realises 24320 (dec_false fact57) (dec_false fact58) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact67) (dec_false fact73) (dec_true fact69) (dec_true fact74) (dec_true fact77) (dec_true fact76) (dec_true fact75) (dec_false fact79) (dec_true fact81)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24320 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.RealScottSpace), inferInstance, realises17⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.RealScottSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.RealScottSpace), inferInstance, ?_⟩
    exact Core.mk_realises 24320 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact69)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact74)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact77)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact76)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact81))
-- 000001100000000: sum(double-ultrafilter, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(T1Space ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (CountablyCompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(SequentialSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (96 : Nat).testBit i.val) :=
  Core.mk_realises 96 (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_true fact87) (dec_true fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (96 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, realises39⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, ?_⟩
    exact Core.mk_realises 96 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact86)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact87)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact96))
-- 000001100011101: sum(telophase, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ))) := ⟨fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (23648 : Nat).testBit i.val) :=
  Core.mk_realises 23648 (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_true fact108) (dec_true fact109) (dec_false fact110) (dec_true fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23648 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, realises43⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, ?_⟩
    exact Core.mk_realises 23648 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact107)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact108)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact110)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact111))
-- 000001100100000: sum(long-circle, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (608 : Nat).testBit i.val) :=
  Core.mk_realises 608 (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_true fact117) (dec_true fact118) (dec_false fact119) (dec_false fact120) (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (608 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, realises44⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, ?_⟩
    exact Core.mk_realises 608 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact116)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact117)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact126))
-- 000001100110001: sum(franklin-compact, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) := ⟨fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (18016 : Nat).testBit i.val) :=
  Core.mk_realises 18016 (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_true fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_true fact136) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_true fact141)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18016 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, realises46⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, ?_⟩
    exact Core.mk_realises 18016 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact131)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact132)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact135)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact136)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact140)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact141))
-- 100000000011001: sum(telophase, sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan)))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan))) := ⟨fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan)) = (fun i ↦ (19457 : Nat).testBit i.val) :=
  Core.mk_realises 19457 (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_true fact152) (dec_true fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19457 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan)), inferInstance, realises61⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.SequentialFan)), inferInstance, ?_⟩
    exact Core.mk_realises 19457 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact147)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact148)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact151)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact152)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact153)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact154)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact155)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact156))
-- 100000000111001: sum(sequential-fan, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (T1Space ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ))) := ⟨fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (19969 : Nat).testBit i.val) :=
  Core.mk_realises 19969 (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_true fact167) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_true fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19969 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ)), inferInstance, realises66⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.SequentialFan) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 19969 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact159)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact160)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact161)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact162)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact163)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact164)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact165)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact166)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact167)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact168)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact169)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact170)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact171))
-- 111110000111001: sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (T1Space TopologyByExample.SequentialFan) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.SequentialFan) ∧ (TopologyByExample.KCSpace TopologyByExample.SequentialFan) ∧ (TopologyByExample.KCSquare TopologyByExample.SequentialFan) ∧ (T2Space TopologyByExample.SequentialFan) ∧ (¬(CompactSpace TopologyByExample.SequentialFan)) ∧ (¬(CountablyCompactSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.SequentialFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.SequentialFan) ∧ (SequentialSpace TopologyByExample.SequentialFan) ∧ (FrechetUrysohnSpace TopologyByExample.SequentialFan) ∧ (¬(FirstCountableTopology TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.SequentialFan) := ⟨fact40, fact172, fact48, fact173, fact47, fact13, fact12, fact43, fact18, fact49, fact22, fact21, fact11, fact42, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow (TopologyByExample.SequentialFan) = (fun i ↦ (19999 : Nat).testBit i.val) :=
  Core.mk_realises 19999 (dec_true fact40) (dec_true fact172) (dec_true fact48) (dec_true fact173) (dec_true fact47) (dec_false fact13) (dec_false fact12) (dec_false fact43) (dec_false fact18) (dec_true fact49) (dec_true fact22) (dec_true fact21) (dec_false fact11) (dec_false fact42) (dec_true fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19999 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.SequentialFan), inferInstance, realises140⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.SequentialFan)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.SequentialFan), inferInstance, ?_⟩
    exact Core.mk_realises 19999 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact172)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact48)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact173)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact18)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact49)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact27))
-- 111111101100010: stone-cech-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (T1Space (Ultrafilter ℕ)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (Ultrafilter ℕ)) ∧ (TopologyByExample.KCSpace (Ultrafilter ℕ)) ∧ (TopologyByExample.KCSquare (Ultrafilter ℕ)) ∧ (T2Space (Ultrafilter ℕ)) ∧ (CompactSpace (Ultrafilter ℕ)) ∧ (CountablyCompactSpace (Ultrafilter ℕ)) ∧ (¬(TopologyByExample.AnticompactSpace (Ultrafilter ℕ))) ∧ (LocallyCompactSpace (Ultrafilter ℕ)) ∧ (TopologyByExample.CoherentSpace (Ultrafilter ℕ)) ∧ (¬(SequentialSpace (Ultrafilter ℕ))) ∧ (¬(FrechetUrysohnSpace (Ultrafilter ℕ))) ∧ (¬(FirstCountableTopology (Ultrafilter ℕ))) ∧ (TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ)) ∧ (¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) := ⟨Shared00.fact88, Shared00.fact98, Shared00.fact78, Shared00.fact92, Shared00.fact77, Shared00.fact70, Shared00.fact85, Shared00.fact74, Shared00.fact95, Shared00.fact79, Shared00.fact97, Shared00.fact91, Shared00.fact89, Shared00.fact90, Shared00.fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (Ultrafilter ℕ) = (fun i ↦ (9087 : Nat).testBit i.val) :=
  Core.mk_realises 9087 (dec_true Shared00.fact88) (dec_true Shared00.fact98) (dec_true Shared00.fact78) (dec_true Shared00.fact92) (dec_true Shared00.fact77) (dec_true Shared00.fact70) (dec_true Shared00.fact85) (dec_false Shared00.fact74) (dec_true Shared00.fact95) (dec_true Shared00.fact79) (dec_false Shared00.fact97) (dec_false Shared00.fact91) (dec_false Shared00.fact89) (dec_true Shared00.fact90) (dec_false Shared00.fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (9087 : Nat).testBit i.val) := by
  first
  | exact ⟨(Ultrafilter ℕ), inferInstance, realises161⟩
  | let smallEquiv := (equivShrink.{0} (Ultrafilter ℕ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Ultrafilter ℕ), inferInstance, ?_⟩
    exact Core.mk_realises 9087 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact88)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.fact98)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared00.fact78)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared00.fact92)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared00.fact77)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact70)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact74)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact95)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared00.fact89)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr Shared00.fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact84))
end TopologyByExample.Slices.WeakSeparation.Witnesses
