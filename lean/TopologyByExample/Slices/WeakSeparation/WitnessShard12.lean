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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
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
import TopologyByExample.Theorems.SpecializationPairs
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
Generated witness proof shard 12 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev sp1 := (ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp2 := (TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)
private noncomputable abbrev sp3 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp4 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp5 := (TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)
private noncomputable abbrev sp6 := (ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)
private theorem fact0 : Finite TopologyByExample.Pseudocircle := inferInstance
private theorem fact1 : T0Space TopologyByExample.Pseudocircle := inferInstance
private theorem fact2 : TopologyByExample.ScatteredSpace TopologyByExample.Pseudocircle :=
  propLogic22 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Pseudocircle)))
private theorem fact3 : PreconnectedSpace TopologyByExample.Pseudocircle := TopologyByExample.Pseudocircle.preconnectedSpace
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_biconnected
private theorem fact5 : ¬(Subsingleton TopologyByExample.Pseudocircle) :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact6 : ¬(TotallyDisconnectedSpace TopologyByExample.Pseudocircle) :=
  propLogic28 _ _ _ fact3 fact5 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.Pseudocircle)))
private theorem fact7 : ¬(T1Space TopologyByExample.Pseudocircle) :=
  propLogic27 _ _ _ fact2 fact6 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact8 : ¬(T1Space (sp2)) :=
  propLogic26 _ _ _ fact7 («conditional_rule.sum-t1» (X := (TopologyByExample.Pseudocircle)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact9 : AlexandrovDiscrete TopologyByExample.Pseudocircle := inferInstance
private theorem fact10 : FirstCountableTopology TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact11 : CompactSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact12 : ¬(NormalSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_normalSpace
private theorem fact13 : ¬(T2Space TopologyByExample.Pseudocircle) :=
  propLogic28 _ _ _ fact11 fact12 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Pseudocircle)))
private theorem fact14 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Pseudocircle) :=
  propLogic28 _ _ _ fact10 fact13 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.Pseudocircle)))
private theorem fact15 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic26 _ _ _ fact14 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Pseudocircle)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact16 : TopologyByExample.BSpace TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact17 : PrespectralSpace TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Pseudocircle)))
private theorem fact18 : ¬(PreirreducibleSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_preirreducibleSpace
private theorem fact19 : ¬(IndiscreteTopology TopologyByExample.Pseudocircle) :=
  propLogic3 _ _ fact18 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact20 : ¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle) :=
  propLogic28 _ _ _ fact3 fact19 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Pseudocircle)))
private theorem fact21 : ¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle) :=
  propLogic23 _ _ _ fact17 fact20 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Pseudocircle)))
private theorem fact22 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic26 _ _ _ fact21 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Pseudocircle)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact23 : ¬(TopologyByExample.KCSquare TopologyByExample.Pseudocircle) :=
  propLogic27 _ _ _ fact11 fact13 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.Pseudocircle)))
private theorem fact24 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic26 _ _ _ fact23 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Pseudocircle)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact25 : ¬(T2Space (sp2)) :=
  propLogic26 _ _ _ fact13 («conditional_rule.sum-t2» (X := (TopologyByExample.Pseudocircle)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact26 : ¬(CompactSpace (sp2)) :=
  propLogic24 _ _ _ Shared01.fact100 («conditional_rule.sum-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact27 : ¬(CountablyCompactSpace (sp2)) :=
  propLogic24 _ _ _ Shared01.fact110 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact28 : TopologyByExample.AnticompactSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact29 : TopologyByExample.AnticompactSpace (sp2) :=
  propLogic25 _ _ _ fact28 Shared01.fact97 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Pseudocircle)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact30 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic24 _ _ _ Shared01.fact114 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact31 : TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact28 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Pseudocircle)))
private theorem fact32 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic25 _ _ _ fact31 Shared01.fact98 («conditional_rule.sum-coherent» (X := (TopologyByExample.Pseudocircle)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact33 : ¬(SequentialSpace (sp2)) :=
  propLogic24 _ _ _ Shared01.fact115 («conditional_rule.sum-sequential» (X := (TopologyByExample.Pseudocircle)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact34 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic24 _ _ _ Shared01.fact107 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Pseudocircle)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact35 : ¬(FirstCountableTopology (sp2)) :=
  propLogic24 _ _ _ Shared01.fact111 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact36 : FrechetUrysohnSpace TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Pseudocircle)))
private theorem fact37 : ¬(ExtremallyDisconnected TopologyByExample.Pseudocircle) :=
  propLogic23 _ _ _ fact3 fact18 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact38 : ¬(DiscreteTopology TopologyByExample.Pseudocircle) :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact39 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Pseudocircle) :=
  propLogic7 _ _ _ fact36 fact38 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Pseudocircle)))
private theorem fact40 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic26 _ _ _ fact39 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Pseudocircle)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact41 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic24 _ _ _ Shared01.fact108 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Pseudocircle)) (Y := (TopologyByExample.LexicographicIntegerOmegaOne)))
private theorem fact42 : ¬(T1Space (sp5)) :=
  propLogic29 _ _ _ fact7 («conditional_rule.sum-t1» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact43 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic29 _ _ _ fact14 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact44 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic29 _ _ _ fact21 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact45 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic29 _ _ _ fact23 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact46 : ¬(T2Space (sp5)) :=
  propLogic29 _ _ _ fact13 («conditional_rule.sum-t2» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact47 : ¬(CompactSpace (sp5)) :=
  propLogic30 _ _ _ Shared03.fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact48 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic30 _ _ _ Shared03.fact13 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact49 : TopologyByExample.AnticompactSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact0 fact28 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact50 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic30 _ _ _ Shared03.fact18 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact51 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact1 fact31 («conditional_rule.sum-coherent» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact52 : ¬(SequentialSpace (sp5)) :=
  propLogic30 _ _ _ Shared03.fact19 («conditional_rule.sum-sequential» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact53 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic30 _ _ _ Shared03.fact15 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact54 : ¬(FirstCountableTopology (sp5)) :=
  propLogic30 _ _ _ Shared03.fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact55 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic29 _ _ _ fact39 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact56 : SecondCountableTopology TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact57 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact58 : TopologyByExample.CountablyTightSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Pseudocircle)))
private theorem fact59 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact11 fact58 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact60 : ¬(T1Space (sp0)) :=
  propLogic70 _ _ _ Shared03.fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact61 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic70 _ _ _ Shared03.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact62 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic70 _ _ _ Shared03.fact147 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact63 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic70 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-square» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact64 : ¬(T2Space (sp0)) :=
  propLogic70 _ _ _ Shared03.fact157 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact65 : ¬(CompactSpace (sp0)) :=
  propLogic71 _ _ _ Shared03.fact196 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact66 : CountablyCompactSpace (sp0) :=
  propLogic69 _ _ _ Shared03.fact143 Shared03.fact204 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact67 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic70 _ _ _ Shared03.fact137 («conditional_rule.sum-anticompact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact68 : LocallyCompactSpace (sp0) :=
  propLogic69 _ _ _ Shared03.fact149 Shared03.fact215 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact69 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic70 _ _ _ Shared03.fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact70 : SequentialSpace (sp0) :=
  propLogic69 _ _ _ Shared03.fact153 Shared03.fact216 («conditional_rule.sum-sequential» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact71 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic71 _ _ _ Shared03.fact206 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact72 : ¬(FirstCountableTopology (sp0)) :=
  propLogic71 _ _ _ Shared03.fact205 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact73 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic70 _ _ _ Shared03.fact155 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact74 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic69 _ _ _ Shared03.fact142 Shared03.fact201 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact75 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic30 _ _ _ Shared02.fact97 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact76 : FirstCountableTopology (sp4) :=
  propLogic31 _ _ _ Shared03.fact197 Shared03.fact145 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact77 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic30 _ _ _ Shared02.fact96 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact78 : ¬(T1Space (sp3)) :=
  propLogic26 _ _ _ Shared03.fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact79 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic26 _ _ _ Shared03.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact80 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic26 _ _ _ Shared03.fact147 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact81 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic26 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-square» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact82 : ¬(T2Space (sp3)) :=
  propLogic26 _ _ _ Shared03.fact157 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact83 : CompactSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact138 Shared03.fact176 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact84 : CountablyCompactSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact143 Shared03.fact181 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact85 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic24 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact86 : LocallyCompactSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact149 Shared03.fact214 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact87 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic26 _ _ _ Shared03.fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact88 : SequentialSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact153 Shared03.fact178 («conditional_rule.sum-sequential» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact89 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact90 : ¬(FirstCountableTopology (sp3)) :=
  propLogic24 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact91 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic24 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact92 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact142 Shared03.fact179 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact93 : CountablyCompactSpace TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact94 : LocallyCompactSpace TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact95 : SequentialSpace TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Pseudocircle)))
private theorem fact96 : T1Space (sp1) :=
  propLogic25 _ _ _ Shared01.fact201 Shared00.fact200 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact97 : TopologyByExample.UniqueSequentialLimitsSpace (sp1) :=
  propLogic25 _ _ _ Shared01.fact202 Shared00.fact221 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact98 : TopologyByExample.KCSpace (sp1) :=
  propLogic25 _ _ _ Shared01.fact175 Shared00.fact208 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact99 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic24 _ _ _ Shared00.fact218 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact100 : ¬(T2Space (sp1)) :=
  propLogic24 _ _ _ Shared00.fact217 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact101 : ¬(CompactSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact178 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact102 : ¬(CountablyCompactSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact187 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact103 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact171 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact104 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic24 _ _ _ Shared00.fact220 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact105 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic25 _ _ _ Shared01.fact176 Shared00.fact209 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact106 : SequentialSpace (sp1) :=
  propLogic25 _ _ _ Shared01.fact196 Shared00.fact212 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact107 : FrechetUrysohnSpace (sp1) :=
  propLogic25 _ _ _ Shared01.fact190 Shared00.fact211 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact108 : ¬(FirstCountableTopology (sp1)) :=
  propLogic24 _ _ _ Shared00.fact203 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact109 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact199 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact110 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic25 _ _ _ Shared01.fact183 Shared00.fact213 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact111 : T1Space (sp6) :=
  propLogic25 _ _ _ Shared01.fact201 Shared03.fact191 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact112 : TopologyByExample.UniqueSequentialLimitsSpace (sp6) :=
  propLogic25 _ _ _ Shared01.fact202 Shared02.fact89 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact113 : TopologyByExample.KCSpace (sp6) :=
  propLogic25 _ _ _ Shared01.fact175 Shared03.fact173 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact114 : TopologyByExample.KCSquare (sp6) :=
  propLogic25 _ _ _ Shared01.fact191 Shared02.fact81 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact115 : T2Space (sp6) :=
  propLogic25 _ _ _ Shared01.fact174 Shared03.fact172 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact116 : ¬(CompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared01.fact178 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact117 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared01.fact187 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact118 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic24 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact119 : LocallyCompactSpace (sp6) :=
  propLogic25 _ _ _ Shared01.fact195 Shared03.fact214 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact120 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic25 _ _ _ Shared01.fact176 Shared03.fact174 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact121 : SequentialSpace (sp6) :=
  propLogic25 _ _ _ Shared01.fact196 Shared03.fact178 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact122 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic24 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact123 : ¬(FirstCountableTopology (sp6)) :=
  propLogic24 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact124 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic24 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact125 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic25 _ _ _ Shared01.fact183 Shared03.fact179 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.FranklinCompact.Space)))
-- 000000010100000: sum(pseudocircle, lexicographic-integer-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(T1Space ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (TopologyByExample.AnticompactSpace ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))) ∧ (¬(SequentialSpace ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)))) := ⟨fact8, fact15, fact22, fact24, fact25, fact26, fact27, fact29, fact30, fact32, fact33, fact34, fact35, fact40, fact41⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)) = (fun i ↦ (640 : Nat).testBit i.val) :=
  Core.mk_realises 640 (dec_false fact8) (dec_false fact15) (dec_false fact22) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact29) (dec_false fact30) (dec_true fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact40) (dec_false fact41)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (640 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)), inferInstance, realises18⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Pseudocircle) ⊕ (TopologyByExample.LexicographicIntegerOmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 640 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact30)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact41))
-- 000000010100001: sum(appert-space, pseudocircle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(T1Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(T2Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.AnticompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(SequentialSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle))) := ⟨fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)) = (fun i ↦ (17024 : Nat).testBit i.val) :=
  Core.mk_realises 17024 (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_true fact49) (dec_false fact50) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17024 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, realises19⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Appert) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, ?_⟩
    exact Core.mk_realises 17024 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact59))
-- 000000101010001: sum(poset-two-zeros, sum(long-ray, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17728 : Nat).testBit i.val) :=
  Core.mk_realises 17728 (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_false fact67) (dec_true fact68) (dec_false fact69) (dec_true fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_true fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17728 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises32⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17728 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact69)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact74))
-- 000000101011101: sum(long-ray, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨Shared00.fact174, Shared00.fact178, Shared00.fact163, Shared00.fact165, Shared00.fact176, Shared00.fact150, Shared00.fact157, fact75, Shared00.fact167, Shared00.fact149, Shared00.fact169, Shared00.fact161, fact76, fact77, Shared00.fact154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (23872 : Nat).testBit i.val) :=
  Core.mk_realises 23872 (dec_false Shared00.fact174) (dec_false Shared00.fact178) (dec_false Shared00.fact163) (dec_false Shared00.fact165) (dec_false Shared00.fact176) (dec_false Shared00.fact150) (dec_true Shared00.fact157) (dec_false fact75) (dec_true Shared00.fact167) (dec_false Shared00.fact149) (dec_true Shared00.fact169) (dec_true Shared00.fact161) (dec_true fact76) (dec_false fact77) (dec_true Shared00.fact154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23872 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises34⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 23872 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr Shared00.fact174)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact178)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact163)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared00.fact165)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared00.fact176)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact150)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact75)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact167)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact149)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared00.fact169)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared00.fact161)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.fact154))
-- 000001100111101: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (CountablyCompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ)) ∧ (SequentialSpace (TopologyByExample.OpenExtension ℚ)) ∧ (FrechetUrysohnSpace (TopologyByExample.OpenExtension ℚ)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension ℚ)) := ⟨Shared02.fact203, Shared02.fact205, Shared02.fact197, Shared02.fact198, Shared02.fact204, Shared02.fact180, Shared02.fact193, Shared02.fact184, Shared02.fact199, Shared02.fact187, Shared02.fact200, Shared02.fact195, Shared02.fact194, Shared02.fact202, Shared02.fact192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (24160 : Nat).testBit i.val) :=
  Core.mk_realises 24160 (dec_false Shared02.fact203) (dec_false Shared02.fact205) (dec_false Shared02.fact197) (dec_false Shared02.fact198) (dec_false Shared02.fact204) (dec_true Shared02.fact180) (dec_true Shared02.fact193) (dec_false Shared02.fact184) (dec_false Shared02.fact199) (dec_true Shared02.fact187) (dec_true Shared02.fact200) (dec_true Shared02.fact195) (dec_true Shared02.fact194) (dec_false Shared02.fact202) (dec_true Shared02.fact192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24160 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, realises48⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OpenExtension ℚ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OpenExtension ℚ), inferInstance, ?_⟩
    exact Core.mk_realises 24160 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr Shared02.fact203)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact205)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact197)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared02.fact198)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared02.fact204)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact180)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact193)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact184)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact199)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared02.fact187)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared02.fact200)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared02.fact195)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared02.fact194)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact202)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared02.fact192))
-- 000001101010001: sum(poset-two-zeros, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (17760 : Nat).testBit i.val) :=
  Core.mk_realises 17760 (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_true fact83) (dec_true fact84) (dec_false fact85) (dec_true fact86) (dec_false fact87) (dec_true fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_true fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17760 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises50⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 17760 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact82)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact87)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact92))
-- 000001101011101: poset-two-zeros
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(T1Space TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.PosetTwoZeros)) ∧ (¬(T2Space TopologyByExample.PosetTwoZeros)) ∧ (CompactSpace TopologyByExample.PosetTwoZeros) ∧ (CountablyCompactSpace TopologyByExample.PosetTwoZeros) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.PosetTwoZeros)) ∧ (LocallyCompactSpace TopologyByExample.PosetTwoZeros) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros)) ∧ (SequentialSpace TopologyByExample.PosetTwoZeros) ∧ (FrechetUrysohnSpace TopologyByExample.PosetTwoZeros) ∧ (FirstCountableTopology TopologyByExample.PosetTwoZeros) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.PosetTwoZeros)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.PosetTwoZeros) := ⟨Shared03.fact156, Shared03.fact158, Shared03.fact147, Shared03.fact148, Shared03.fact157, Shared03.fact138, Shared03.fact143, Shared03.fact137, Shared03.fact149, Shared03.fact136, Shared03.fact153, Shared03.fact146, Shared03.fact145, Shared03.fact155, Shared03.fact142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow (TopologyByExample.PosetTwoZeros) = (fun i ↦ (23904 : Nat).testBit i.val) :=
  Core.mk_realises 23904 (dec_false Shared03.fact156) (dec_false Shared03.fact158) (dec_false Shared03.fact147) (dec_false Shared03.fact148) (dec_false Shared03.fact157) (dec_true Shared03.fact138) (dec_true Shared03.fact143) (dec_false Shared03.fact137) (dec_true Shared03.fact149) (dec_false Shared03.fact136) (dec_true Shared03.fact153) (dec_true Shared03.fact146) (dec_true Shared03.fact145) (dec_false Shared03.fact155) (dec_true Shared03.fact142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23904 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.PosetTwoZeros), inferInstance, realises52⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.PosetTwoZeros)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.PosetTwoZeros), inferInstance, ?_⟩
    exact Core.mk_realises 23904 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr Shared03.fact156)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact147)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared03.fact148)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared03.fact157)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact138)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact137)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact136)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact153)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared03.fact146)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared03.fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact155)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact142))
-- 000001111111101: pseudocircle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(T1Space TopologyByExample.Pseudocircle)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Pseudocircle)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.Pseudocircle)) ∧ (¬(T2Space TopologyByExample.Pseudocircle)) ∧ (CompactSpace TopologyByExample.Pseudocircle) ∧ (CountablyCompactSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.Pseudocircle) ∧ (LocallyCompactSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle) ∧ (SequentialSpace TopologyByExample.Pseudocircle) ∧ (FrechetUrysohnSpace TopologyByExample.Pseudocircle) ∧ (FirstCountableTopology TopologyByExample.Pseudocircle) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Pseudocircle)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Pseudocircle) := ⟨fact7, fact14, fact21, fact23, fact13, fact11, fact93, fact28, fact94, fact31, fact95, fact36, fact10, fact39, fact58⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (TopologyByExample.Pseudocircle) = (fun i ↦ (24544 : Nat).testBit i.val) :=
  Core.mk_realises 24544 (dec_false fact7) (dec_false fact14) (dec_false fact21) (dec_false fact23) (dec_false fact13) (dec_true fact11) (dec_true fact93) (dec_true fact28) (dec_true fact94) (dec_true fact31) (dec_true fact95) (dec_true fact36) (dec_true fact10) (dec_false fact39) (dec_true fact58)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24544 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Pseudocircle), inferInstance, realises57⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Pseudocircle)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Pseudocircle), inferInstance, ?_⟩
    exact Core.mk_realises 24544 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact93)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact28)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact94)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact31)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact95)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact36)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact58))
-- 111000000111001: sum(plane, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (19975 : Nat).testBit i.val) :=
  Core.mk_realises 19975 (dec_true fact96) (dec_true fact97) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_true fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19975 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises124⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 19975 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact96)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact97)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact104)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact105)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact106)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact109)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact110))
-- 111110001110001: sum(plane, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18207 : Nat).testBit i.val) :=
  Core.mk_realises 18207 (dec_true fact111) (dec_true fact112) (dec_true fact113) (dec_true fact114) (dec_true fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_true fact119) (dec_true fact120) (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18207 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises144⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18207 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact111)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact112)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact113)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact114)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact118)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact119)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact120)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact124)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact125))
end TopologyByExample.Slices.WeakSeparation.Witnesses
