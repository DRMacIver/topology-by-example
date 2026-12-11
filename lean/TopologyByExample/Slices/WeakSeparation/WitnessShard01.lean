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
public import TopologyByExample.Spaces.ArensSpace
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffExamples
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
public import TopologyByExample.Theorems.MADLabelled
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
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp1 := (TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)
private noncomputable abbrev sp2 := (OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp3 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)
private noncomputable abbrev sp4 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)
private noncomputable abbrev sp5 := (TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)
private theorem fact0 : T1Space (sp4) :=
  propLogic25 _ _ _ Shared02.fact247 Shared01.fact5 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic26 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic26 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic26 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact4 : ¬(T2Space (sp4)) :=
  propLogic26 _ _ _ Shared02.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact5 : ¬(CompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact16 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact6 : ¬(CountablyCompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact21 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact7 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact8 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact23 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact9 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic26 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact10 : SequentialSpace (sp4) :=
  propLogic25 _ _ _ Shared02.fact245 Shared01.fact11 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact11 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact13 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact12 : ¬(FirstCountableTopology (sp4)) :=
  propLogic24 _ _ _ Shared01.fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic24 _ _ _ Shared01.fact6 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact14 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic25 _ _ _ Shared02.fact232 Shared01.fact12 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact15 : T1Space (sp3) :=
  propLogic31 _ _ _ Shared03.fact21 Shared02.fact2 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact16 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact39 («conditional_rule.sum-unique-sequential-limits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact17 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact23 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact18 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic30 _ _ _ Shared03.fact36 («conditional_rule.sum-kc-square» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact19 : ¬(T2Space (sp3)) :=
  propLogic30 _ _ _ Shared03.fact35 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact20 : ¬(CompactSpace (sp3)) :=
  propLogic29 _ _ _ Shared02.fact9 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact21 : ¬(CountablyCompactSpace (sp3)) :=
  propLogic29 _ _ _ Shared02.fact8 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact22 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact24 («conditional_rule.sum-anticompact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact23 : WeaklyLocallyCompactSpace TopologyByExample.DeletedTychonoffPlank := TopologyByExample.DeletedTychonoffPlank.weaklyLocallyCompactSpace
private theorem fact24 : RegularSpace TopologyByExample.DeletedTychonoffPlank :=
  propLogic12 _ _ _ Shared02.fact1 fact23 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact25 : LocallyCompactSpace TopologyByExample.DeletedTychonoffPlank :=
  propLogic12 _ _ _ fact24 fact23 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact26 : LocallyCompactSpace (sp3) :=
  propLogic31 _ _ _ Shared03.fact37 fact25 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact27 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic31 _ _ _ Shared03.fact26 Shared02.fact6 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact28 : ¬(SequentialSpace (sp3)) :=
  propLogic29 _ _ _ Shared02.fact11 («conditional_rule.sum-sequential» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact29 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic29 _ _ _ Shared02.fact12 («conditional_rule.sum-frechet-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact30 : ¬(FirstCountableTopology (sp3)) :=
  propLogic29 _ _ _ Shared02.fact14 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact31 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact40 («conditional_rule.sum-sequentially-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact32 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic29 _ _ _ Shared02.fact13 («conditional_rule.sum-countable-tightness» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact33 : LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ Shared03.fact214 Shared03.fact37 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact34 : T1Space (sp0) :=
  propLogic31 _ _ _ Shared01.fact5 Shared00.fact200 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact35 : TopologyByExample.UniqueSequentialLimitsSpace (sp0) :=
  propLogic31 _ _ _ Shared01.fact24 Shared00.fact221 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact36 : TopologyByExample.KCSpace (sp0) :=
  propLogic31 _ _ _ Shared01.fact8 Shared00.fact208 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact37 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic29 _ _ _ Shared00.fact218 («conditional_rule.sum-kc-square» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact38 : ¬(T2Space (sp0)) :=
  propLogic29 _ _ _ Shared00.fact217 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact39 : ¬(CompactSpace (sp0)) :=
  propLogic30 _ _ _ Shared01.fact16 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact40 : ¬(CountablyCompactSpace (sp0)) :=
  propLogic30 _ _ _ Shared01.fact21 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact41 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic30 _ _ _ Shared01.fact7 («conditional_rule.sum-anticompact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact42 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic30 _ _ _ Shared01.fact23 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact43 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic31 _ _ _ Shared01.fact9 Shared00.fact209 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact44 : SequentialSpace (sp0) :=
  propLogic31 _ _ _ Shared01.fact11 Shared00.fact212 («conditional_rule.sum-sequential» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact45 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic30 _ _ _ Shared01.fact13 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact46 : ¬(FirstCountableTopology (sp0)) :=
  propLogic30 _ _ _ Shared01.fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact47 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic30 _ _ _ Shared01.fact6 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact48 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic31 _ _ _ Shared01.fact12 Shared00.fact213 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact49 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
private theorem fact50 : T1Space (sp2) :=
  propLogic31 _ _ _ Shared03.fact96 fact49 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact51 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact52 : TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic22 _ _ _ fact51 fact49 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact53 : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact54 : TopologyByExample.UniqueSequentialLimitsSpace (sp2) :=
  propLogic31 _ _ _ Shared03.fact97 fact53 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact55 : TopologyByExample.KCSpace (sp2) :=
  propLogic31 _ _ _ Shared03.fact82 fact52 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact56 : TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ) :=
  propLogic6 _ _ _ fact49 fact51 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact57 : TopologyByExample.KCSquare (sp2) :=
  propLogic31 _ _ _ Shared03.fact85 fact56 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact58 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
private theorem fact59 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact60 : ¬(T2Space (sp2)) :=
  propLogic29 _ _ _ fact59 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact61 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic39 _ _ _ fact56 fact59 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact62 : ¬(CompactSpace (sp2)) :=
  propLogic29 _ _ _ fact61 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact63 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
private theorem fact64 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ _ fact63 fact61 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact65 : ¬(CountablyCompactSpace (sp2)) :=
  propLogic29 _ _ _ fact64 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact66 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact68 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact67 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem fact68 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact67 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact69 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic66 _ _ _ _ fact51 fact49 fact68 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact70 : ¬(LocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact71 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic29 _ _ _ fact70 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact72 : TopologyByExample.CoherentSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact73 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic31 _ _ _ Shared03.fact71 fact72 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact74 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic22 _ _ _ fact51 fact49 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact75 : ¬(SequentialSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic42 _ _ _ fact74 fact68 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact76 : ¬(SequentialSpace (sp2)) :=
  propLogic29 _ _ _ fact75 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact77 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ _ fact74 fact68 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact78 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic29 _ _ _ fact77 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact79 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact77 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact80 : ¬(FirstCountableTopology (sp2)) :=
  propLogic29 _ _ _ fact79 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact81 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact95 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact82 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact72 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact83 : T1Space (sp5) :=
  propLogic31 _ _ _ fact49 Shared00.fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact84 : TopologyByExample.UniqueSequentialLimitsSpace (sp5) :=
  propLogic31 _ _ _ fact53 Shared00.fact98 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact85 : TopologyByExample.KCSpace (sp5) :=
  propLogic31 _ _ _ fact52 Shared00.fact78 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact86 : TopologyByExample.KCSquare (sp5) :=
  propLogic31 _ _ _ fact56 Shared00.fact92 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact87 : ¬(T2Space (sp5)) :=
  propLogic30 _ _ _ fact59 («conditional_rule.sum-t2» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact88 : ¬(CompactSpace (sp5)) :=
  propLogic30 _ _ _ fact61 («conditional_rule.sum-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact89 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic30 _ _ _ fact64 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact90 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic29 _ _ _ Shared00.fact74 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact91 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic30 _ _ _ fact70 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact92 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic31 _ _ _ fact72 Shared00.fact79 («conditional_rule.sum-coherent» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact93 : ¬(SequentialSpace (sp5)) :=
  propLogic30 _ _ _ fact75 («conditional_rule.sum-sequential» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact94 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic30 _ _ _ fact77 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact95 : ¬(FirstCountableTopology (sp5)) :=
  propLogic30 _ _ _ fact79 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact96 : TopologyByExample.SequentiallyDiscreteSpace (sp5) :=
  propLogic31 _ _ _ fact74 Shared00.fact90 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact97 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic29 _ _ _ Shared00.fact84 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact98 : T1Space (sp1) :=
  propLogic31 _ _ _ fact49 Shared01.fact104 («conditional_rule.sum-t1» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact99 : TopologyByExample.UniqueSequentialLimitsSpace (sp1) :=
  propLogic31 _ _ _ fact53 Shared01.fact116 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact100 : TopologyByExample.KCSpace (sp1) :=
  propLogic31 _ _ _ fact52 Shared01.fact112 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact101 : TopologyByExample.KCSquare (sp1) :=
  propLogic31 _ _ _ fact56 Shared01.fact113 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact102 : ¬(T2Space (sp1)) :=
  propLogic30 _ _ _ fact59 («conditional_rule.sum-t2» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact103 : ¬(CompactSpace (sp1)) :=
  propLogic30 _ _ _ fact61 («conditional_rule.sum-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact104 : ¬(CountablyCompactSpace (sp1)) :=
  propLogic30 _ _ _ fact64 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact105 : TopologyByExample.AnticompactSpace (sp1) :=
  propLogic31 _ _ _ fact51 Shared01.fact97 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact106 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic30 _ _ _ fact70 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact107 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic31 _ _ _ fact72 Shared01.fact98 («conditional_rule.sum-coherent» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact108 : ¬(SequentialSpace (sp1)) :=
  propLogic30 _ _ _ fact75 («conditional_rule.sum-sequential» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact109 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic30 _ _ _ fact77 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact110 : ¬(FirstCountableTopology (sp1)) :=
  propLogic30 _ _ _ fact79 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact111 : TopologyByExample.SequentiallyDiscreteSpace (sp1) :=
  propLogic31 _ _ _ fact74 Shared01.fact105 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact112 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic29 _ _ _ Shared01.fact108 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact113 : TopologyByExample.KCSquare TopologyByExample.DeletedTychonoffPlank :=
  propLogic0 _ _ Shared02.fact1 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact114 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
private theorem fact115 : T2Space Circle :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
private theorem fact116 : T1Space Circle :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
private theorem fact117 : TopologyByExample.KCSpace Circle :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
private theorem fact118 : TopologyByExample.UniqueSequentialLimitsSpace Circle :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Circle)))
private theorem fact119 : TopologyByExample.KCSquare Circle :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (Circle)))
private theorem fact120 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
private theorem fact121 : CountablyCompactSpace Circle :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
private theorem fact122 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
private theorem fact123 : ¬(TopologyByExample.AnticompactSpace Circle) :=
  propLogic39 _ _ _ fact120 fact122 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (Circle)))
private theorem fact124 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
private theorem fact125 : LocallyCompactSpace Circle :=
  propLogic10 _ _ _ fact124 fact120 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
private theorem fact126 : TopologyByExample.CoherentSpace Circle :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle)))
private theorem fact127 : FirstCountableTopology Circle :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
private theorem fact128 : FrechetUrysohnSpace Circle :=
  propLogic4 _ _ fact127 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)))
private theorem fact129 : SequentialSpace Circle :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)))
private theorem fact130 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
private theorem fact131 : LocallyPathConnectedSpace Circle :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
private theorem fact132 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
private theorem fact133 : ¬(DiscreteTopology Circle) :=
  propLogic1 _ _ fact132 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
private theorem fact134 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  propLogic7 _ _ _ fact131 fact133 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Circle)))
private theorem fact135 : ¬(TopologyByExample.SequentiallyDiscreteSpace Circle) :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Circle)))
private theorem fact136 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Circle)))
-- 100000000010001: sum(telophase, arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)) = (fun i ↦ (17409 : Nat).testBit i.val) :=
  Core.mk_realises 17409 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_true fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_true fact14)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17409 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)), inferInstance, realises60⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ArensSpace)), inferInstance, ?_⟩
    exact Core.mk_realises 17409 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact14))
-- 100000001100000: sum(cofinite-naturals, deleted-tychonoff-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.KCSquare ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.AnticompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (¬(SequentialSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(FrechetUrysohnSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) := ⟨fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact26, fact27, fact28, fact29, fact30, fact31, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)) = (fun i ↦ (769 : Nat).testBit i.val) :=
  Core.mk_realises 769 (dec_true fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_true fact26) (dec_true fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (769 : Nat).testBit i.val) := by
  first
  | exact ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)), inferInstance, realises72⟩
  | let smallEquiv := (equivShrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)), inferInstance, ?_⟩
    exact Core.mk_realises 769 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact26)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact32))
-- 100001101110001: sum(franklin-compact, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) := ⟨Shared03.fact192, Shared03.fact194, Shared03.fact187, Shared03.fact188, Shared03.fact193, Shared03.fact177, Shared03.fact182, Shared03.fact171, fact33, Shared03.fact175, Shared03.fact189, Shared03.fact186, Shared03.fact185, Shared03.fact190, Shared03.fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (18273 : Nat).testBit i.val) :=
  Core.mk_realises 18273 (dec_true Shared03.fact192) (dec_false Shared03.fact194) (dec_false Shared03.fact187) (dec_false Shared03.fact188) (dec_false Shared03.fact193) (dec_true Shared03.fact177) (dec_true Shared03.fact182) (dec_false Shared03.fact171) (dec_true fact33) (dec_true Shared03.fact175) (dec_true Shared03.fact189) (dec_false Shared03.fact186) (dec_false Shared03.fact185) (dec_false Shared03.fact190) (dec_true Shared03.fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18273 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, realises107⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 18273 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared03.fact192)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact194)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact187)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared03.fact188)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared03.fact193)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact177)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact182)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact171)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact33)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared03.fact175)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact189)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact186)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared03.fact185)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact190)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact180))
-- 100001101111101: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (T1Space (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSquare (CofiniteTopology ℕ))) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (CountablyCompactSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.AnticompactSpace (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℕ)) ∧ (SequentialSpace (CofiniteTopology ℕ)) ∧ (FrechetUrysohnSpace (CofiniteTopology ℕ)) ∧ (FirstCountableTopology (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.CountablyTightSpace (CofiniteTopology ℕ)) := ⟨Shared03.fact21, Shared03.fact39, Shared03.fact23, Shared03.fact36, Shared03.fact35, Shared03.fact27, Shared03.fact32, Shared03.fact24, Shared03.fact37, Shared03.fact26, Shared03.fact38, Shared03.fact34, Shared03.fact33, Shared03.fact40, Shared03.fact31⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (24417 : Nat).testBit i.val) :=
  Core.mk_realises 24417 (dec_true Shared03.fact21) (dec_false Shared03.fact39) (dec_false Shared03.fact23) (dec_false Shared03.fact36) (dec_false Shared03.fact35) (dec_true Shared03.fact27) (dec_true Shared03.fact32) (dec_false Shared03.fact24) (dec_true Shared03.fact37) (dec_true Shared03.fact26) (dec_true Shared03.fact38) (dec_true Shared03.fact34) (dec_true Shared03.fact33) (dec_false Shared03.fact40) (dec_true Shared03.fact31)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24417 : Nat).testBit i.val) := by
  first
  | exact ⟨(CofiniteTopology ℕ), inferInstance, realises109⟩
  | let smallEquiv := (equivShrink.{0} (CofiniteTopology ℕ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (CofiniteTopology ℕ), inferInstance, ?_⟩
    exact Core.mk_realises 24417 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared03.fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared03.fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared03.fact35)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact27)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact24)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact37)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared03.fact26)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact38)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared03.fact34)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared03.fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact40)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact31))
-- 111000000110001: sum(arens-space, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (SequentialSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (17927 : Nat).testBit i.val) :=
  Core.mk_realises 17927 (dec_true fact34) (dec_true fact35) (dec_true fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_true fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_true fact48)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17927 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises123⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 17927 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact48))
-- 111100000100000: sum(long-circle, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact50, fact54, fact55, fact57, fact60, fact62, fact65, fact66, fact71, fact73, fact76, fact78, fact80, fact81, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (527 : Nat).testBit i.val) :=
  Core.mk_realises 527 (dec_true fact50) (dec_true fact54) (dec_true fact55) (dec_true fact57) (dec_false fact60) (dec_false fact62) (dec_false fact65) (dec_false fact66) (dec_false fact71) (dec_true fact73) (dec_false fact76) (dec_false fact78) (dec_false fact80) (dec_false fact81) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (527 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, realises131⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, ?_⟩
    exact Core.mk_realises 527 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact50)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact55)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact82))
-- 111100000100010: sum(cocountable-reals, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) := ⟨fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8719 : Nat).testBit i.val) :=
  Core.mk_realises 8719 (dec_true fact83) (dec_true fact84) (dec_true fact85) (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_true fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8719 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)), inferInstance, realises133⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8719 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact84)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact95)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact97))
-- 111100010100010: sum(cocountable-reals, lexicographic-integer-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (TopologyByExample.AnticompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(SequentialSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) := ⟨fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)) = (fun i ↦ (8847 : Nat).testBit i.val) :=
  Core.mk_realises 8847 (dec_true fact98) (dec_true fact99) (dec_true fact100) (dec_true fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_false fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true fact111) (dec_false fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8847 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)), inferInstance, realises134⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CocountableTopology ℝ) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 8847 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact98)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact99)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact100)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact104)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact110)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact112))
-- 111110001100000: deleted-tychonoff-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (T1Space TopologyByExample.DeletedTychonoffPlank) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DeletedTychonoffPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.DeletedTychonoffPlank) ∧ (TopologyByExample.KCSquare TopologyByExample.DeletedTychonoffPlank) ∧ (T2Space TopologyByExample.DeletedTychonoffPlank) ∧ (¬(CompactSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(CountablyCompactSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (LocallyCompactSpace TopologyByExample.DeletedTychonoffPlank) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DeletedTychonoffPlank) ∧ (¬(SequentialSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.DeletedTychonoffPlank)) := ⟨Shared02.fact2, Shared02.fact15, Shared02.fact5, fact113, Shared02.fact1, Shared02.fact9, Shared02.fact8, Shared02.fact4, fact25, Shared02.fact6, Shared02.fact11, Shared02.fact12, Shared02.fact14, Shared02.fact3, Shared02.fact13⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow (TopologyByExample.DeletedTychonoffPlank) = (fun i ↦ (799 : Nat).testBit i.val) :=
  Core.mk_realises 799 (dec_true Shared02.fact2) (dec_true Shared02.fact15) (dec_true Shared02.fact5) (dec_true fact113) (dec_true Shared02.fact1) (dec_false Shared02.fact9) (dec_false Shared02.fact8) (dec_false Shared02.fact4) (dec_true fact25) (dec_true Shared02.fact6) (dec_false Shared02.fact11) (dec_false Shared02.fact12) (dec_false Shared02.fact14) (dec_false Shared02.fact3) (dec_false Shared02.fact13)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (799 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DeletedTychonoffPlank), inferInstance, realises142⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DeletedTychonoffPlank)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DeletedTychonoffPlank), inferInstance, ?_⟩
    exact Core.mk_realises 799 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared02.fact2)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared02.fact15)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared02.fact5)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact113)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared02.fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact4)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact25)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared02.fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared02.fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact13))
-- 111111101111101: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (T1Space Circle) ∧ (TopologyByExample.UniqueSequentialLimitsSpace Circle) ∧ (TopologyByExample.KCSpace Circle) ∧ (TopologyByExample.KCSquare Circle) ∧ (T2Space Circle) ∧ (CompactSpace Circle) ∧ (CountablyCompactSpace Circle) ∧ (¬(TopologyByExample.AnticompactSpace Circle)) ∧ (LocallyCompactSpace Circle) ∧ (TopologyByExample.CoherentSpace Circle) ∧ (SequentialSpace Circle) ∧ (FrechetUrysohnSpace Circle) ∧ (FirstCountableTopology Circle) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace Circle)) ∧ (TopologyByExample.CountablyTightSpace Circle) := ⟨fact116, fact118, fact117, fact119, fact115, fact120, fact121, fact123, fact125, fact126, fact129, fact128, fact127, fact135, fact136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow (Circle) = (fun i ↦ (24447 : Nat).testBit i.val) :=
  Core.mk_realises 24447 (dec_true fact116) (dec_true fact118) (dec_true fact117) (dec_true fact119) (dec_true fact115) (dec_true fact120) (dec_true fact121) (dec_false fact123) (dec_true fact125) (dec_true fact126) (dec_true fact129) (dec_true fact128) (dec_true fact127) (dec_false fact135) (dec_true fact136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24447 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle), inferInstance, realises164⟩
  | let smallEquiv := (equivShrink.{0} (Circle)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle), inferInstance, ?_⟩
    exact Core.mk_realises 24447 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact116)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact118)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact117)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact119)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact115)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact120)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact125)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact126)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact129)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact128)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact135)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact136))
end TopologyByExample.Slices.WeakSeparation.Witnesses
