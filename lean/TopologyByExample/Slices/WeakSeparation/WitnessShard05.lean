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
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.DomainTheorySeedValues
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
import TopologyByExample.Theorems.MultipleOriginArcs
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
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp1 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp2 := (OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp3 := (OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp4 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)
private noncomputable abbrev sp5 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)
private noncomputable abbrev sp6 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp7 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase)
private noncomputable abbrev sp8 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc)
private noncomputable abbrev sp9 := TopologyByExample.LineWithOrigins Bool
private theorem fact0 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
private theorem fact1 : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact2 : ¬(T1Space (sp1)) :=
  propLogic26 _ _ _ fact1 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact3 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic26 _ _ _ fact3 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact5 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic24 _ _ _ Shared01.fact36 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact6 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic24 _ _ _ Shared01.fact37 («conditional_rule.sum-kc-square» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact7 : ¬(T2Space (sp1)) :=
  propLogic24 _ _ _ Shared01.fact40 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact8 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
private theorem fact9 : ¬(CompactSpace (sp1)) :=
  propLogic26 _ _ _ fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact10 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
private theorem fact11 : LindelofSpace TopologyByExample.JohnstoneDcpoSpace :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(CountablyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic9 _ _ _ fact11 fact8 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(CountablyCompactSpace (sp1)) :=
  propLogic26 _ _ _ fact12 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact14 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic24 _ _ _ Shared01.fact26 («conditional_rule.sum-anticompact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact15 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
private theorem fact16 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic26 _ _ _ fact16 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact18 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic24 _ _ _ Shared01.fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact19 : ¬(SequentialSpace (sp1)) :=
  propLogic24 _ _ _ Shared01.fact34 («conditional_rule.sum-sequential» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact20 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic24 _ _ _ Shared01.fact35 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact21 : ¬(FirstCountableTopology (sp1)) :=
  propLogic24 _ _ _ Shared01.fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact22 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic26 _ _ _ fact23 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact25 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic24 _ _ _ Shared01.fact30 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact26 : ¬(T1Space (sp6)) :=
  propLogic29 _ _ _ Shared03.fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact27 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic29 _ _ _ Shared03.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic29 _ _ _ Shared03.fact147 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact29 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic29 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-square» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact30 : ¬(T2Space (sp6)) :=
  propLogic29 _ _ _ Shared03.fact157 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact31 : ¬(CompactSpace (sp6)) :=
  propLogic30 _ _ _ Shared01.fact71 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact32 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic30 _ _ _ Shared01.fact70 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact33 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic30 _ _ _ Shared01.fact66 («conditional_rule.sum-anticompact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact34 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic30 _ _ _ Shared01.fact75 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact35 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic29 _ _ _ Shared03.fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact36 : SequentialSpace (sp6) :=
  propLogic31 _ _ _ Shared01.fact72 Shared03.fact153 («conditional_rule.sum-sequential» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact37 : FrechetUrysohnSpace (sp6) :=
  propLogic31 _ _ _ Shared01.fact60 Shared03.fact146 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact38 : FirstCountableTopology (sp6) :=
  propLogic31 _ _ _ Shared01.fact59 Shared03.fact145 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact39 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic30 _ _ _ Shared01.fact65 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact40 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic31 _ _ _ Shared01.fact73 Shared03.fact142 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact41 : ¬(T1Space (sp3)) :=
  propLogic29 _ _ _ fact1 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact42 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic29 _ _ _ fact3 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact43 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
private theorem fact44 : ¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact45 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic29 _ _ _ fact44 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact46 : ¬(TopologyByExample.KCSquare TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact47 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic29 _ _ _ fact46 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact48 : ¬(T2Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact49 : ¬(T2Space (sp3)) :=
  propLogic29 _ _ _ fact48 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact50 : ¬(CompactSpace (sp3)) :=
  propLogic29 _ _ _ fact8 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact51 : ¬(CountablyCompactSpace (sp3)) :=
  propLogic29 _ _ _ fact12 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact52 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact68 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact53 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic29 _ _ _ fact16 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact54 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
private theorem fact55 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic31 _ _ _ Shared03.fact71 fact54 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact56 : ¬(SequentialSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact79 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact57 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact80 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact58 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
private theorem fact59 : ¬(FirstCountableTopology (sp3)) :=
  propLogic29 _ _ _ fact58 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact60 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic29 _ _ _ fact23 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact61 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact72 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact62 : ¬(T1Space (sp8)) :=
  propLogic26 _ _ _ Shared02.fact158 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.HalfDisc)))
private theorem fact63 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic26 _ _ _ Shared02.fact164 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.HalfDisc)))
private theorem fact64 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic26 _ _ _ Shared02.fact144 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.HalfDisc)))
private theorem fact65 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic26 _ _ _ Shared02.fact145 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.HalfDisc)))
private theorem fact66 : ¬(T2Space (sp8)) :=
  propLogic26 _ _ _ Shared02.fact163 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.HalfDisc)))
private theorem fact67 : ¬(CompactSpace (sp8)) :=
  propLogic24 _ _ _ Shared01.fact71 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.HalfDisc)))
private theorem fact68 : ¬(CountablyCompactSpace (sp8)) :=
  propLogic24 _ _ _ Shared01.fact70 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.HalfDisc)))
private theorem fact69 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic24 _ _ _ Shared01.fact66 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.HalfDisc)))
private theorem fact70 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic24 _ _ _ Shared01.fact75 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.HalfDisc)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic25 _ _ _ Shared02.fact123 Shared01.fact68 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.HalfDisc)))
private theorem fact72 : SequentialSpace (sp8) :=
  propLogic25 _ _ _ Shared02.fact152 Shared01.fact72 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.HalfDisc)))
private theorem fact73 : FrechetUrysohnSpace (sp8) :=
  propLogic25 _ _ _ Shared02.fact140 Shared01.fact60 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.HalfDisc)))
private theorem fact74 : FirstCountableTopology (sp8) :=
  propLogic25 _ _ _ Shared02.fact139 Shared01.fact59 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.HalfDisc)))
private theorem fact75 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic24 _ _ _ Shared01.fact65 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.HalfDisc)))
private theorem fact76 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic25 _ _ _ Shared02.fact129 Shared01.fact73 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.HalfDisc)))
private theorem fact77 : T1Space (sp4) :=
  propLogic25 _ _ _ Shared02.fact247 Shared01.fact104 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact78 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic26 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact79 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic26 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact80 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic26 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact81 : ¬(T2Space (sp4)) :=
  propLogic26 _ _ _ Shared02.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact82 : ¬(CompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact100 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact83 : ¬(CountablyCompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact110 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact84 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic26 _ _ _ Shared00.fact180 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact85 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact114 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact86 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic26 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact87 : ¬(SequentialSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact115 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact88 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact107 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact89 : ¬(FirstCountableTopology (sp4)) :=
  propLogic24 _ _ _ Shared01.fact111 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact90 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic26 _ _ _ Shared00.fact196 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact91 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact108 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact92 : T1Space (sp7) :=
  propLogic31 _ _ _ Shared01.fact58 Shared02.fact247 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.Telophase)))
private theorem fact93 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic29 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.Telophase)))
private theorem fact94 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic29 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.Telophase)))
private theorem fact95 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic29 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-square» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.Telophase)))
private theorem fact96 : ¬(T2Space (sp7)) :=
  propLogic29 _ _ _ Shared02.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.Telophase)))
private theorem fact97 : ¬(CompactSpace (sp7)) :=
  propLogic30 _ _ _ Shared01.fact71 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.Telophase)))
private theorem fact98 : ¬(CountablyCompactSpace (sp7)) :=
  propLogic30 _ _ _ Shared01.fact70 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.Telophase)))
private theorem fact99 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic30 _ _ _ Shared01.fact66 («conditional_rule.sum-anticompact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.Telophase)))
private theorem fact100 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic30 _ _ _ Shared01.fact75 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.Telophase)))
private theorem fact101 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic29 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.Telophase)))
private theorem fact102 : SequentialSpace (sp7) :=
  propLogic31 _ _ _ Shared01.fact72 Shared02.fact245 («conditional_rule.sum-sequential» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.Telophase)))
private theorem fact103 : FrechetUrysohnSpace (sp7) :=
  propLogic31 _ _ _ Shared01.fact60 Shared02.fact244 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.Telophase)))
private theorem fact104 : FirstCountableTopology (sp7) :=
  propLogic31 _ _ _ Shared01.fact59 Shared02.fact243 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.Telophase)))
private theorem fact105 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic30 _ _ _ Shared01.fact65 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.Telophase)))
private theorem fact106 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic31 _ _ _ Shared01.fact73 Shared02.fact232 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.Telophase)))
private theorem fact107 : T1Space (sp5) :=
  propLogic31 _ _ _ Shared03.fact21 Shared01.fact104 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact108 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic30 _ _ _ Shared03.fact39 («conditional_rule.sum-unique-sequential-limits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact109 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic30 _ _ _ Shared03.fact23 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact110 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic30 _ _ _ Shared03.fact36 («conditional_rule.sum-kc-square» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact111 : ¬(T2Space (sp5)) :=
  propLogic30 _ _ _ Shared03.fact35 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact112 : ¬(CompactSpace (sp5)) :=
  propLogic29 _ _ _ Shared01.fact100 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact113 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic29 _ _ _ Shared01.fact110 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact114 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic30 _ _ _ Shared03.fact24 («conditional_rule.sum-anticompact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact115 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic29 _ _ _ Shared01.fact114 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact116 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact26 Shared01.fact98 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact117 : ¬(SequentialSpace (sp5)) :=
  propLogic29 _ _ _ Shared01.fact115 («conditional_rule.sum-sequential» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact118 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic29 _ _ _ Shared01.fact107 («conditional_rule.sum-frechet-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact119 : ¬(FirstCountableTopology (sp5)) :=
  propLogic29 _ _ _ Shared01.fact111 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact120 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic30 _ _ _ Shared03.fact40 («conditional_rule.sum-sequentially-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact121 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic29 _ _ _ Shared01.fact108 («conditional_rule.sum-countable-tightness» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact122 : T1Space (sp9) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
private theorem fact123 : T1Space (sp2) :=
  propLogic31 _ _ _ Shared03.fact96 fact122 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp9)))
private theorem fact124 : FirstCountableTopology (sp9) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact125 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
private theorem fact126 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  have h240 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h240
  (by
    let I := Bool
    let h_nontrivial := h240
    exact (TopologyByExample.not_arcConnectedSpace_lineWithOrigins))
private theorem fact127 : ¬(T2Space (sp9)) :=
  propLogic7 _ _ _ fact125 fact126 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact128 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp9)) :=
  propLogic28 _ _ _ fact124 fact127 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp9)))
private theorem fact129 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic29 _ _ _ fact128 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp9)))
private theorem fact130 : ¬(TopologyByExample.CoherentSpace (sp9)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
private theorem fact131 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic3 _ _ fact130 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp9)))
private theorem fact132 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic29 _ _ _ fact131 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp9)))
private theorem fact133 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic3 _ _ fact131 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (sp9)))
private theorem fact134 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic29 _ _ _ fact133 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp9)))
private theorem fact135 : ¬(T2Space (sp2)) :=
  propLogic29 _ _ _ fact127 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp9)))
private theorem fact136 : ¬(TopologyByExample.PseudocompactSpace (sp9)) :=
  have h258 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h258
  have h259 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h258
    exact (inferInstance))
  let : Nonempty Bool := h259
  (by
    let I := Bool
    let h_nontrivial := h258
    let h_nonempty := h259
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
private theorem fact137 : ¬(CountablyCompactSpace (sp9)) :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (sp9)))
private theorem fact138 : ¬(CompactSpace (sp9)) :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (sp9)))
private theorem fact139 : ¬(CompactSpace (sp2)) :=
  propLogic29 _ _ _ fact138 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp9)))
private theorem fact140 : ¬(CountablyCompactSpace (sp2)) :=
  propLogic29 _ _ _ fact137 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp9)))
private theorem fact141 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic1 _ _ fact130 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (sp9)))
private theorem fact142 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic29 _ _ _ fact141 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp9)))
private theorem fact143 : LocallyCompactSpace (sp9) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
private theorem fact144 : LocallyCompactSpace (sp2) :=
  propLogic31 _ _ _ Shared03.fact88 fact143 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp9)))
private theorem fact145 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic29 _ _ _ fact130 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp9)))
private theorem fact146 : ¬(SequentialSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact79 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp9)))
private theorem fact147 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact80 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp9)))
private theorem fact148 : ¬(FirstCountableTopology (sp2)) :=
  propLogic30 _ _ _ Shared03.fact78 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp9)))
private theorem fact149 : ¬(Subsingleton (sp9)) :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (sp9)))
private theorem fact150 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic33 _ _ _ fact125 fact149 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp9)))
private theorem fact151 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact152 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic29 _ _ _ fact151 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp9)))
private theorem fact153 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact72 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp9)))
private theorem fact154 : T1Space (sp0) :=
  propLogic31 _ _ _ Shared03.fact191 fact122 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact155 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic29 _ _ _ fact128 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact156 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic29 _ _ _ fact131 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact157 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic29 _ _ _ fact133 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact158 : ¬(T2Space (sp0)) :=
  propLogic29 _ _ _ fact127 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact159 : ¬(CompactSpace (sp0)) :=
  propLogic29 _ _ _ fact138 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact160 : ¬(CountablyCompactSpace (sp0)) :=
  propLogic29 _ _ _ fact137 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact161 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic30 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact162 : LocallyCompactSpace (sp0) :=
  propLogic31 _ _ _ Shared03.fact214 fact143 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact163 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic29 _ _ _ fact130 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact164 : FrechetUrysohnSpace (sp9) :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp9)))
private theorem fact165 : SequentialSpace (sp9) :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp9)))
private theorem fact166 : SequentialSpace (sp0) :=
  propLogic31 _ _ _ Shared03.fact178 fact165 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact167 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic30 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact168 : ¬(FirstCountableTopology (sp0)) :=
  propLogic30 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact169 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic30 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact170 : SecondCountableTopology (sp9) :=
  have h326 : Finite Bool := inferInstance
  let : Finite Bool := h326
  have h327 : Countable Bool := (by
    let I := Bool
    let h_finite := h326
    exact (inferInstance))
  let : Countable Bool := h327
  (by
    let I := Bool
    let h_finite := h326
    let h_countable := h327
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact171 : TopologyByExample.HereditarilySeparableSpace (sp9) :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (sp9)))
private theorem fact172 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic0 _ _ fact171 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (sp9)))
private theorem fact173 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic31 _ _ _ Shared03.fact179 fact172 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
-- 000000000000000: sum(johnstone-dcpo, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact2, fact4, fact5, fact6, fact7, fact9, fact13, fact14, fact17, fact18, fact19, fact20, fact21, fact24, fact25⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (0 : Nat).testBit i.val) :=
  Core.mk_realises 0 (dec_false fact2) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact9) (dec_false fact13) (dec_false fact14) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact24) (dec_false fact25)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (0 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises0⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 0 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact25))
-- 000000000011101: sum(half-disc, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FrechetUrysohnSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (23552 : Nat).testBit i.val) :=
  Core.mk_realises 23552 (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact36) (dec_true fact37) (dec_true fact38) (dec_false fact39) (dec_true fact40)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23552 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises4⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 23552 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact36)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact37)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact40))
-- 000000000100000: sum(long-circle, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact41, fact42, fact45, fact47, fact49, fact50, fact51, fact52, fact53, fact55, fact56, fact57, fact59, fact60, fact61⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (512 : Nat).testBit i.val) :=
  Core.mk_realises 512 (dec_false fact41) (dec_false fact42) (dec_false fact45) (dec_false fact47) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact55) (dec_false fact56) (dec_false fact57) (dec_false fact59) (dec_false fact60) (dec_false fact61)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (512 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, realises5⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, ?_⟩
    exact Core.mk_realises 512 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact61))
-- 000000000111101: sum(odd-even, half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc))) ∧ (FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc))) ∧ (FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc))) := ⟨fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc)) = (fun i ↦ (24064 : Nat).testBit i.val) :=
  Core.mk_realises 24064 (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_true fact74) (dec_false fact75) (dec_true fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24064 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc)), inferInstance, realises9⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.HalfDisc)), inferInstance, ?_⟩
    exact Core.mk_realises 24064 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact71)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact72)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact75)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact76))
-- 100000000000000: sum(telophase, lexicographic-integer-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) := ⟨fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)) = (fun i ↦ (1 : Nat).testBit i.val) :=
  Core.mk_realises 1 (dec_true fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (1 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)), inferInstance, realises58⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 1 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact91))
-- 100000000011101: sum(half-disc, telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase)))) ∧ (SequentialSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase))) ∧ (FrechetUrysohnSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase))) := ⟨fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase)) = (fun i ↦ (23553 : Nat).testBit i.val) :=
  Core.mk_realises 23553 (dec_true fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true fact102) (dec_true fact103) (dec_true fact104) (dec_false fact105) (dec_true fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23553 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase)), inferInstance, realises62⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.Telophase)), inferInstance, ?_⟩
    exact Core.mk_realises 23553 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact106))
-- 100000000100000: sum(cofinite-naturals, lexicographic-integer-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.AnticompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(SequentialSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) := ⟨fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)) = (fun i ↦ (513 : Nat).testBit i.val) :=
  Core.mk_realises 513 (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (513 : Nat).testBit i.val) := by
  first
  | exact ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)), inferInstance, realises63⟩
  | let smallEquiv := (equivShrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 513 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact115)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact121))
-- 100000001000000: sum(long-circle, line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)))) := ⟨fact123, fact129, fact132, fact134, fact135, fact139, fact140, fact142, fact144, fact145, fact146, fact147, fact148, fact152, fact153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (257 : Nat).testBit i.val) :=
  Core.mk_realises 257 (dec_true fact123) (dec_false fact129) (dec_false fact132) (dec_false fact134) (dec_false fact135) (dec_false fact139) (dec_false fact140) (dec_false fact142) (dec_true fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact152) (dec_false fact153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (257 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, realises68⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, ?_⟩
    exact Core.mk_realises 257 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact142)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact147)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact148)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact153))
-- 100000001010001: sum(franklin-compact, line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))) := ⟨fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact166, fact167, fact168, fact169, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (17665 : Nat).testBit i.val) :=
  Core.mk_realises 17665 (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_true fact162) (dec_false fact163) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17665 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, realises69⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.LineWithOrigins Bool)), inferInstance, ?_⟩
    exact Core.mk_realises 17665 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact154)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact155)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact156)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact159)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact160)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact161)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact162)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact163)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact166)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact167)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact168)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact169)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact173))
-- 100000001011101: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (SequentialSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (FrechetUrysohnSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨fact122, fact128, fact131, fact133, fact127, fact138, fact137, fact141, fact143, fact130, fact165, fact164, fact124, fact151, fact172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (23809 : Nat).testBit i.val) :=
  Core.mk_realises 23809 (dec_true fact122) (dec_false fact128) (dec_false fact131) (dec_false fact133) (dec_false fact127) (dec_false fact138) (dec_false fact137) (dec_false fact141) (dec_true fact143) (dec_false fact130) (dec_true fact165) (dec_true fact164) (dec_true fact124) (dec_false fact151) (dec_true fact172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23809 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, realises71⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.LineWithOrigins Bool)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.LineWithOrigins Bool), inferInstance, ?_⟩
    exact Core.mk_realises 23809 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact141)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact130)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact165)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact164)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact151)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact172))
-- 111110010100010: lexicographic-integer-omega-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (T1Space TopologyByExample.LexicographicIntegerOmegaOne) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (TopologyByExample.KCSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (TopologyByExample.KCSquare TopologyByExample.LexicographicIntegerOmegaOne) ∧ (T2Space TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(CompactSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (¬(CountablyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(LocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(SequentialSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (¬(FirstCountableTopology TopologyByExample.LexicographicIntegerOmegaOne)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntegerOmegaOne) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntegerOmegaOne)) := ⟨Shared01.fact104, Shared01.fact116, Shared01.fact112, Shared01.fact113, Shared01.fact103, Shared01.fact100, Shared01.fact110, Shared01.fact97, Shared01.fact114, Shared01.fact98, Shared01.fact115, Shared01.fact107, Shared01.fact111, Shared01.fact105, Shared01.fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow (TopologyByExample.LexicographicIntegerOmegaOne) = (fun i ↦ (8863 : Nat).testBit i.val) :=
  Core.mk_realises 8863 (dec_true Shared01.fact104) (dec_true Shared01.fact116) (dec_true Shared01.fact112) (dec_true Shared01.fact113) (dec_true Shared01.fact103) (dec_false Shared01.fact100) (dec_false Shared01.fact110) (dec_true Shared01.fact97) (dec_false Shared01.fact114) (dec_true Shared01.fact98) (dec_false Shared01.fact115) (dec_false Shared01.fact107) (dec_false Shared01.fact111) (dec_true Shared01.fact105) (dec_false Shared01.fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8863 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.LexicographicIntegerOmegaOne), inferInstance, realises147⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.LexicographicIntegerOmegaOne)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.LexicographicIntegerOmegaOne), inferInstance, ?_⟩
    exact Core.mk_realises 8863 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact104)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.fact116)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.fact112)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared01.fact113)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared01.fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact110)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact114)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.fact111)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr Shared01.fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact108))
end TopologyByExample.Slices.WeakSeparation.Witnesses
