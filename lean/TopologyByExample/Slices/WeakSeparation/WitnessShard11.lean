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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OrdinalFan
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.TightNovak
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
import TopologyByExample.Theorems.TightMore
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev sp1 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)
private noncomputable abbrev sp2 := (TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp3 := (TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp4 := (TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp5 := (TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)
private noncomputable abbrev sp6 := (TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp7 := (TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp8 := (TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev sp9 := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)
private noncomputable abbrev sp10 := (TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp11 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp12 := (TopologyByExample.Appert) ⊕ (OnePoint ℚ)
private theorem fact0 : ¬(T1Space (sp0)) :=
  propLogic73 _ _ _ Shared03.fact252 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp4)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic73 _ _ _ Shared03.fact256 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp4)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic73 _ _ _ Shared03.fact242 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp4)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic73 _ _ _ Shared03.fact244 («conditional_rule.sum-kc-square» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp4)))
private theorem fact4 : ¬(T2Space (sp0)) :=
  propLogic73 _ _ _ Shared03.fact254 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp4)))
private theorem fact5 : TopologyByExample.KCSquare TopologyByExample.OrdinalFan := TopologyByExample.OrdinalFan.instKCSquare
private theorem fact6 : ¬(T2Space TopologyByExample.OrdinalFan) := TopologyByExample.OrdinalFan.not_t2Space
private theorem fact7 : ¬(CompactSpace TopologyByExample.OrdinalFan) :=
  propLogic35 _ _ _ fact5 fact6 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.OrdinalFan)))
private theorem fact8 : ¬(CompactSpace (sp4)) :=
  propLogic40 _ _ _ fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact9 : ¬(CompactSpace (sp0)) :=
  propLogic74 _ _ _ fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp4)))
private theorem fact10 : CountablyCompactSpace TopologyByExample.OrdinalFan := TopologyByExample.OrdinalFan.instCountablyCompactSpace
private theorem fact11 : CountablyCompactSpace (sp4) :=
  propLogic38 _ _ _ fact10 Shared03.fact100 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact12 : CountablyCompactSpace (sp0) :=
  propLogic72 _ _ _ Shared03.fact236 fact11 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp4)))
private theorem fact13 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic73 _ _ _ Shared01.fact137 («conditional_rule.sum-anticompact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp4)))
private theorem fact14 : TopologyByExample.KCSpace TopologyByExample.OrdinalFan :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.OrdinalFan)))
private theorem fact15 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OrdinalFan :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OrdinalFan)))
private theorem fact16 : T1Space TopologyByExample.OrdinalFan :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OrdinalFan)))
private theorem fact17 : TopologyByExample.WellFilteredSpace TopologyByExample.OrdinalFan :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.OrdinalFan)))
private theorem fact18 : TopologyByExample.CoherentSpace TopologyByExample.OrdinalFan :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OrdinalFan)))
private theorem fact19 : ¬(LocallyCompactSpace TopologyByExample.OrdinalFan) :=
  propLogic5 _ _ _ _ _ fact16 fact17 fact18 fact6 (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.OrdinalFan)))
private theorem fact20 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic40 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact21 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic74 _ _ _ fact20 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp4)))
private theorem fact22 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic73 _ _ _ Shared03.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp4)))
private theorem fact23 : FrechetUrysohnSpace TopologyByExample.OrdinalFan := TopologyByExample.OrdinalFan.instFrechetUrysohnSpace
private theorem fact24 : SequentialSpace TopologyByExample.OrdinalFan :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OrdinalFan)))
private theorem fact25 : SequentialSpace (sp4) :=
  propLogic38 _ _ _ fact24 Shared03.fact98 («conditional_rule.sum-sequential» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact26 : SequentialSpace (sp0) :=
  propLogic72 _ _ _ Shared03.fact248 fact25 («conditional_rule.sum-sequential» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp4)))
private theorem fact27 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic39 _ _ _ Shared03.fact103 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact28 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic74 _ _ _ fact27 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp4)))
private theorem fact29 : ¬(FirstCountableTopology (sp4)) :=
  propLogic39 _ _ _ Shared03.fact104 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact30 : ¬(FirstCountableTopology (sp0)) :=
  propLogic74 _ _ _ fact29 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp4)))
private theorem fact31 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic73 _ _ _ Shared01.fact153 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp4)))
private theorem fact32 : TopologyByExample.CountablyTightSpace TopologyByExample.OrdinalFan :=
  propLogic0 _ _ fact24 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OrdinalFan)))
private theorem fact33 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic38 _ _ _ fact32 Shared03.fact99 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact34 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic72 _ _ _ Shared03.fact233 fact33 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp4)))
private theorem fact35 : ¬(T1Space (sp7)) :=
  propLogic65 _ _ _ Shared03.fact252 («conditional_rule.sum-t1» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact36 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic65 _ _ _ Shared03.fact256 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact37 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic65 _ _ _ Shared03.fact242 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact38 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic65 _ _ _ Shared03.fact244 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact39 : ¬(T2Space (sp7)) :=
  propLogic66 _ _ _ fact6 («conditional_rule.sum-t2» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact40 : ¬(CompactSpace (sp7)) :=
  propLogic66 _ _ _ fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact41 : CountablyCompactSpace (sp7) :=
  propLogic67 _ _ _ fact10 Shared03.fact236 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact42 : SeqCompactSpace TopologyByExample.OrdinalFan :=
  propLogic32 _ _ _ fact24 fact10 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.OrdinalFan)))
private theorem fact43 : ¬(Finite TopologyByExample.OrdinalFan) :=
  propLogic12 _ _ fact7 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OrdinalFan)))
private theorem fact44 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.OrdinalFan) :=
  propLogic4 _ _ _ fact42 fact43 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.OrdinalFan)))
private theorem fact45 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic66 _ _ _ fact44 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact46 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic66 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact47 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic65 _ _ _ Shared03.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact48 : SequentialSpace (sp7) :=
  propLogic67 _ _ _ fact24 Shared03.fact248 («conditional_rule.sum-sequential» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact49 : FrechetUrysohnSpace (sp7) :=
  propLogic67 _ _ _ fact23 Shared03.fact240 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact50 : ¬(FirstCountableTopology TopologyByExample.OrdinalFan) :=
  propLogic4 _ _ _ fact15 fact6 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.OrdinalFan)))
private theorem fact51 : ¬(FirstCountableTopology (sp7)) :=
  propLogic66 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OrdinalFan) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OrdinalFan)))
private theorem fact53 : ¬(DiscreteTopology TopologyByExample.OrdinalFan) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OrdinalFan)))
private theorem fact54 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OrdinalFan) :=
  propLogic3 _ _ _ fact23 fact53 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OrdinalFan)))
private theorem fact55 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic66 _ _ _ fact54 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact56 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic67 _ _ _ fact32 Shared03.fact233 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : ¬(T1Space (sp1)) :=
  propLogic66 _ _ _ Shared03.fact86 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact58 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic66 _ _ _ Shared03.fact89 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact59 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic66 _ _ _ Shared03.fact68 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact60 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic66 _ _ _ Shared03.fact73 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact61 : ¬(T2Space (sp1)) :=
  propLogic66 _ _ _ Shared03.fact87 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact62 : ¬(CompactSpace (sp1)) :=
  propLogic65 _ _ _ fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact63 : CountablyCompactSpace (sp1) :=
  propLogic67 _ _ _ Shared03.fact54 fact10 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact64 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic66 _ _ _ Shared03.fact37 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact65 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic65 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact66 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic67 _ _ _ Shared03.fact38 fact18 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact67 : SequentialSpace (sp1) :=
  propLogic67 _ _ _ Shared03.fact78 fact24 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact68 : FrechetUrysohnSpace (sp1) :=
  propLogic67 _ _ _ Shared03.fact59 fact23 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact69 : ¬(FirstCountableTopology (sp1)) :=
  propLogic65 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact70 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic66 _ _ _ Shared03.fact83 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact71 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic67 _ _ _ Shared03.fact51 fact32 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact72 : T1Space (sp9) :=
  propLogic67 _ _ _ Shared01.fact66 fact16 («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact73 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact68 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact74 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact62 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact75 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic66 _ _ _ Shared01.fact63 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact76 : ¬(T2Space (sp9)) :=
  propLogic66 _ _ _ Shared01.fact67 («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact77 : ¬(CompactSpace (sp9)) :=
  propLogic65 _ _ _ fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact78 : CountablyCompactSpace (sp9) :=
  propLogic67 _ _ _ Shared01.fact56 fact10 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact79 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact51 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact80 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact58 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact81 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact50 («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact82 : SequentialSpace (sp9) :=
  propLogic67 _ _ _ Shared01.fact64 fact24 («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact83 : FrechetUrysohnSpace (sp9) :=
  propLogic67 _ _ _ Shared01.fact61 fact23 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact84 : ¬(FirstCountableTopology (sp9)) :=
  propLogic65 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact85 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact65 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact86 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic67 _ _ _ Shared01.fact55 fact32 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.OrdinalFan)))
private theorem fact87 : T1Space (sp8) :=
  propLogic38 _ _ _ fact16 Shared02.fact21 («conditional_rule.sum-t1» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact88 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic39 _ _ _ Shared02.fact22 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact89 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic39 _ _ _ Shared02.fact23 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact90 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic39 _ _ _ Shared02.fact33 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact91 : ¬(T2Space (sp8)) :=
  propLogic39 _ _ _ Shared02.fact37 («conditional_rule.sum-t2» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact92 : ¬(CompactSpace (sp8)) :=
  propLogic40 _ _ _ fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact93 : CountablyCompactSpace (sp8) :=
  propLogic38 _ _ _ fact10 Shared02.fact30 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact94 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic39 _ _ _ Shared02.fact24 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact95 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic39 _ _ _ Shared02.fact34 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact96 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic38 _ _ _ fact18 Shared02.fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact97 : SequentialSpace (sp8) :=
  propLogic38 _ _ _ fact24 Shared02.fact35 («conditional_rule.sum-sequential» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact98 : FrechetUrysohnSpace (sp8) :=
  propLogic38 _ _ _ fact23 Shared02.fact32 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact99 : ¬(FirstCountableTopology (sp8)) :=
  propLogic40 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact100 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic39 _ _ _ Shared02.fact36 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact101 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic38 _ _ _ fact32 Shared02.fact29 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact102 : T1Space (sp11) :=
  propLogic38 _ _ _ Shared01.fact131 Shared03.fact185 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact103 : TopologyByExample.UniqueSequentialLimitsSpace (sp11) :=
  propLogic38 _ _ _ Shared01.fact134 Shared03.fact216 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact104 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic39 _ _ _ Shared03.fact186 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact105 : ¬(TopologyByExample.KCSquare (sp11)) :=
  propLogic39 _ _ _ Shared03.fact202 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact106 : ¬(T2Space (sp11)) :=
  propLogic39 _ _ _ Shared03.fact214 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact107 : ¬(CompactSpace (sp11)) :=
  propLogic40 _ _ _ Shared01.fact107 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact108 : ¬(CountablyCompactSpace (sp11)) :=
  propLogic40 _ _ _ Shared01.fact116 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact109 : ¬(TopologyByExample.AnticompactSpace (sp11)) :=
  propLogic39 _ _ _ Shared03.fact187 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact110 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic39 _ _ _ Shared03.fact208 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact111 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic38 _ _ _ Shared01.fact105 Shared03.fact188 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact112 : ¬(SequentialSpace (sp11)) :=
  propLogic39 _ _ _ Shared03.fact211 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact113 : ¬(FrechetUrysohnSpace (sp11)) :=
  propLogic39 _ _ _ Shared03.fact201 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact114 : ¬(FirstCountableTopology (sp11)) :=
  propLogic39 _ _ _ Shared03.fact200 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact115 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp11)) :=
  propLogic39 _ _ _ Shared03.fact213 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact116 : TopologyByExample.CountablyTightSpace (sp11) :=
  propLogic38 _ _ _ Shared01.fact112 Shared03.fact194 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact117 : T1Space (sp3) :=
  propLogic38 _ _ _ fact16 Shared02.fact45 («conditional_rule.sum-t1» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact118 : TopologyByExample.UniqueSequentialLimitsSpace (sp3) :=
  propLogic38 _ _ _ fact15 Shared02.fact54 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact119 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic39 _ _ _ Shared02.fact49 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact120 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic39 _ _ _ Shared02.fact50 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact121 : ¬(T2Space (sp3)) :=
  propLogic39 _ _ _ Shared02.fact53 («conditional_rule.sum-t2» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact122 : ¬(CompactSpace (sp3)) :=
  propLogic40 _ _ _ fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact123 : CountablyCompactSpace (sp3) :=
  propLogic38 _ _ _ fact10 Shared02.fact44 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact124 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic39 _ _ _ Shared02.fact39 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact125 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic40 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact126 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic39 _ _ _ Shared02.fact38 («conditional_rule.sum-coherent» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact127 : ¬(SequentialSpace (sp3)) :=
  propLogic39 _ _ _ Shared02.fact47 («conditional_rule.sum-sequential» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact128 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic39 _ _ _ Shared02.fact48 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact129 : ¬(FirstCountableTopology (sp3)) :=
  propLogic39 _ _ _ Shared02.fact46 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact130 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic40 _ _ _ fact54 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact131 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic39 _ _ _ Shared02.fact43 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact132 : T1Space (sp2) :=
  propLogic38 _ _ _ Shared01.fact90 Shared03.fact185 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact133 : TopologyByExample.UniqueSequentialLimitsSpace (sp2) :=
  propLogic38 _ _ _ Shared01.fact91 Shared03.fact216 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact134 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic39 _ _ _ Shared03.fact186 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact135 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic39 _ _ _ Shared03.fact202 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact136 : ¬(T2Space (sp2)) :=
  propLogic39 _ _ _ Shared03.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact137 : ¬(CompactSpace (sp2)) :=
  propLogic40 _ _ _ Shared01.fact75 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact138 : CountablyCompactSpace (sp2) :=
  propLogic38 _ _ _ Shared01.fact79 Shared03.fact195 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact139 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic39 _ _ _ Shared03.fact187 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact140 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic40 _ _ _ Shared01.fact88 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact141 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic38 _ _ _ Shared01.fact73 Shared03.fact188 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact142 : ¬(SequentialSpace (sp2)) :=
  propLogic40 _ _ _ Shared01.fact83 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact143 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic40 _ _ _ Shared01.fact84 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact144 : ¬(FirstCountableTopology (sp2)) :=
  propLogic40 _ _ _ Shared01.fact82 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact145 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic39 _ _ _ Shared03.fact213 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact146 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic40 _ _ _ Shared01.fact78 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact147 : T1Space (sp6) :=
  propLogic38 _ _ _ Shared03.fact155 Shared03.fact185 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact148 : TopologyByExample.UniqueSequentialLimitsSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact156 Shared03.fact216 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact149 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic39 _ _ _ Shared03.fact186 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact150 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic39 _ _ _ Shared03.fact202 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact151 : ¬(T2Space (sp6)) :=
  propLogic39 _ _ _ Shared03.fact214 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact152 : ¬(CompactSpace (sp6)) :=
  propLogic40 _ _ _ Shared03.fact136 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact153 : CountablyCompactSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact149 Shared03.fact195 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact154 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic40 _ _ _ Shared03.fact138 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact155 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic39 _ _ _ Shared03.fact208 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact156 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact142 Shared03.fact188 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact157 : ¬(SequentialSpace (sp6)) :=
  propLogic39 _ _ _ Shared03.fact211 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact158 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic39 _ _ _ Shared03.fact201 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact159 : ¬(FirstCountableTopology (sp6)) :=
  propLogic39 _ _ _ Shared03.fact200 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact160 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic40 _ _ _ Shared03.fact154 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact161 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact148 Shared03.fact194 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact162 : T1Space (OnePoint ℚ) :=
  propLogic26 _ _ Shared02.fact125 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
private theorem fact163 : T1Space (sp12) :=
  propLogic38 _ _ _ Shared02.fact4 fact162 («conditional_rule.sum-t1» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact164 : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint ℚ) :=
  propLogic27 _ _ Shared02.fact122 («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (ℚ)))
private theorem fact165 : TopologyByExample.UniqueSequentialLimitsSpace (sp12) :=
  propLogic38 _ _ _ Shared02.fact20 fact164 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact166 : TopologyByExample.KCSpace (OnePoint ℚ) :=
  propLogic77 _ _ _ _ _ _ _ _ _ _ Shared02.fact121 Shared02.fact119 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact167 : TopologyByExample.KCSpace (sp12) :=
  propLogic38 _ _ _ Shared02.fact17 fact166 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact168 : CompactSpace (OnePoint ℚ) :=
  propLogic21 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
private theorem fact169 : ¬(T2Space (OnePoint ℚ)) :=
  propLogic64 _ _ _ Shared02.fact115 («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
private theorem fact170 : ¬(TopologyByExample.KCSquare (OnePoint ℚ)) :=
  propLogic16 _ _ _ fact168 fact169 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (OnePoint ℚ)))
private theorem fact171 : ¬(TopologyByExample.KCSquare (sp12)) :=
  propLogic39 _ _ _ fact170 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact172 : ¬(T2Space (sp12)) :=
  propLogic39 _ _ _ fact169 («conditional_rule.sum-t2» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact173 : ¬(CompactSpace (sp12)) :=
  propLogic40 _ _ _ Shared02.fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact174 : ¬(CountablyCompactSpace (sp12)) :=
  propLogic40 _ _ _ Shared02.fact13 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact175 : TopologyByExample.HasNontrivialConvergentSequence ℚ :=
  propLogic18 _ _ _ Shared02.fact125 Shared02.fact124 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (ℚ)) (h2 := h2))
private theorem fact176 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint ℚ) :=
  propLogic0 _ _ fact175 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (ℚ)))
private theorem fact177 : ¬(TopologyByExample.AnticompactSpace (OnePoint ℚ)) :=
  propLogic19 _ _ fact176 (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (OnePoint ℚ)))
private theorem fact178 : ¬(TopologyByExample.AnticompactSpace (sp12)) :=
  propLogic39 _ _ _ fact177 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact179 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic40 _ _ _ Shared02.fact18 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact180 : TopologyByExample.CoherentSpace (OnePoint ℚ) :=
  propLogic20 _ _ _ _ _ _ _ _ _ _ Shared02.fact121 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact181 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic38 _ _ _ Shared02.fact1 fact180 («conditional_rule.sum-coherent» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact182 : ¬(SequentialSpace (sp12)) :=
  propLogic40 _ _ _ Shared02.fact19 («conditional_rule.sum-sequential» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact183 : ¬(FrechetUrysohnSpace (sp12)) :=
  propLogic40 _ _ _ Shared02.fact15 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact184 : ¬(FirstCountableTopology (sp12)) :=
  propLogic40 _ _ _ Shared02.fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact185 : FrechetUrysohnSpace (OnePoint ℚ) := TopologyByExample.OpcRationals.frechet
private theorem fact186 : ¬(DiscreteTopology (OnePoint ℚ)) :=
  propLogic31 _ _ Shared02.fact116 («conditional_rule.one-point-compactification-not-discrete» (X := (ℚ)))
private theorem fact187 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint ℚ)) :=
  propLogic3 _ _ _ fact185 fact186 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (OnePoint ℚ)))
private theorem fact188 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp12)) :=
  propLogic39 _ _ _ fact187 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact189 : SequentialSpace (OnePoint ℚ) :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint ℚ)))
private theorem fact190 : TopologyByExample.CountablyTightSpace (OnePoint ℚ) :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint ℚ)))
private theorem fact191 : TopologyByExample.CountablyTightSpace (sp12) :=
  propLogic38 _ _ _ Shared02.fact11 fact190 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact192 : T1Space (sp10) :=
  propLogic38 _ _ _ Shared00.fact209 fact162 («conditional_rule.sum-t1» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact193 : TopologyByExample.UniqueSequentialLimitsSpace (sp10) :=
  propLogic38 _ _ _ Shared00.fact210 fact164 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact194 : TopologyByExample.KCSpace (sp10) :=
  propLogic38 _ _ _ Shared00.fact203 fact166 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact195 : ¬(TopologyByExample.KCSquare (sp10)) :=
  propLogic39 _ _ _ fact170 («conditional_rule.sum-kc-square» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact196 : ¬(T2Space (sp10)) :=
  propLogic39 _ _ _ fact169 («conditional_rule.sum-t2» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact197 : ¬(CompactSpace (sp10)) :=
  propLogic40 _ _ _ Shared00.fact194 («conditional_rule.sum-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact198 : CountablyCompactSpace (OnePoint ℚ) :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint ℚ)))
private theorem fact199 : CountablyCompactSpace (sp10) :=
  propLogic38 _ _ _ Shared00.fact196 fact198 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact200 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic39 _ _ _ fact177 («conditional_rule.sum-anticompact» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact201 : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogic63 _ _ _ _ _ _ _ _ _ _ Shared02.fact123 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact202 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic39 _ _ _ fact201 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact203 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic38 _ _ _ Shared00.fact192 fact180 («conditional_rule.sum-coherent» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact204 : ¬(SequentialSpace (sp10)) :=
  propLogic40 _ _ _ Shared00.fact208 («conditional_rule.sum-sequential» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact205 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic40 _ _ _ Shared00.fact202 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact206 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
private theorem fact207 : ¬(FirstCountableTopology (sp10)) :=
  propLogic39 _ _ _ fact206 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact208 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic39 _ _ _ fact187 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact209 : TopologyByExample.CountablyTightSpace (sp10) :=
  propLogic38 _ _ _ Shared00.fact195 fact190 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.TightNovak.Space)) (Y := (OnePoint ℚ)))
private theorem fact210 : T1Space (sp5) :=
  propLogic67 _ _ _ fact16 Shared00.fact209 («conditional_rule.sum-t1» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact211 : TopologyByExample.UniqueSequentialLimitsSpace (sp5) :=
  propLogic67 _ _ _ fact15 Shared00.fact210 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact212 : TopologyByExample.KCSpace (sp5) :=
  propLogic67 _ _ _ fact14 Shared00.fact203 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact213 : TopologyByExample.KCSquare (sp5) :=
  propLogic67 _ _ _ fact5 Shared00.fact204 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact214 : ¬(T2Space (sp5)) :=
  propLogic66 _ _ _ fact6 («conditional_rule.sum-t2» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact215 : ¬(CompactSpace (sp5)) :=
  propLogic66 _ _ _ fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact216 : CountablyCompactSpace (sp5) :=
  propLogic67 _ _ _ fact10 Shared00.fact196 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact217 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic66 _ _ _ fact44 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact218 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic66 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact219 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic67 _ _ _ fact18 Shared00.fact192 («conditional_rule.sum-coherent» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact220 : ¬(SequentialSpace (sp5)) :=
  propLogic65 _ _ _ Shared00.fact208 («conditional_rule.sum-sequential» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact221 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic65 _ _ _ Shared00.fact202 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact222 : ¬(FirstCountableTopology (sp5)) :=
  propLogic66 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact223 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic66 _ _ _ fact54 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact224 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic67 _ _ _ fact32 Shared00.fact195 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact225 : T1Space (sp4) :=
  propLogic38 _ _ _ fact16 Shared03.fact112 («conditional_rule.sum-t1» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact226 : TopologyByExample.UniqueSequentialLimitsSpace (sp4) :=
  propLogic38 _ _ _ fact15 Shared03.fact113 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact227 : TopologyByExample.KCSpace (sp4) :=
  propLogic38 _ _ _ fact14 Shared03.fact96 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact228 : TopologyByExample.KCSquare (sp4) :=
  propLogic38 _ _ _ fact5 Shared03.fact105 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact229 : ¬(T2Space (sp4)) :=
  propLogic40 _ _ _ fact6 («conditional_rule.sum-t2» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact230 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic39 _ _ _ Shared03.fact94 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact231 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic38 _ _ _ fact18 Shared03.fact97 («conditional_rule.sum-coherent» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact232 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic39 _ _ _ Shared03.fact111 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OrdinalFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
-- 000000100010001: sum(poset-two-zeros, sum(ordinal-fan, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact9, fact12, fact13, fact21, fact22, fact26, fact28, fact30, fact31, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17472 : Nat).testBit i.val) :=
  Core.mk_realises 17472 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact9) (dec_true fact12) (dec_false fact13) (dec_false fact21) (dec_false fact22) (dec_true fact26) (dec_false fact28) (dec_false fact30) (dec_false fact31) (dec_true fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17472 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises25⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17472 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact34))
-- 000000100011001: sum(ordinal-fan, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(T1Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CountablyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact45, fact46, fact47, fact48, fact49, fact51, fact55, fact56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (19520 : Nat).testBit i.val) :=
  Core.mk_realises 19520 (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_true fact41) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_true fact48) (dec_true fact49) (dec_false fact51) (dec_false fact55) (dec_true fact56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19520 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises26⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 19520 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact48)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact56))
-- 000000100111001: sum(either-or, ordinal-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan))) ∧ (SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan))) := ⟨fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)) = (fun i ↦ (20032 : Nat).testBit i.val) :=
  Core.mk_realises 20032 (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_true fact67) (dec_true fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20032 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)), inferInstance, realises31⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OrdinalFan)), inferInstance, ?_⟩
    exact Core.mk_realises 20032 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact67)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact71))
-- 100000100011001: sum(multi-fan, ordinal-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan))) := ⟨fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)) = (fun i ↦ (19521 : Nat).testBit i.val) :=
  Core.mk_realises 19521 (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_true fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true fact82) (dec_true fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19521 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)), inferInstance, realises89⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.OrdinalFan)), inferInstance, ?_⟩
    exact Core.mk_realises 19521 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact82)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact86))
-- 100000100111001: sum(ordinal-fan, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (T1Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (CountablyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (SequentialSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan))) := ⟨fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (20033 : Nat).testBit i.val) :=
  Core.mk_realises 20033 (dec_true fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_true fact97) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_true fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20033 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises94⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 20033 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact96)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact97)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact101))
-- 110000000100001: sum(plane, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (16899 : Nat).testBit i.val) :=
  Core.mk_realises 16899 (dec_true fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_true fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16899 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, realises130⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, ?_⟩
    exact Core.mk_realises 16899 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact110)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact115)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact116))
-- 110000100000000: sum(ordinal-fan, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (T1Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (67 : Nat).testBit i.val) :=
  Core.mk_realises 67 (dec_true fact117) (dec_true fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (67 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises136⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 67 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact117)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact131))
-- 110000100100000: sum(novak-space, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (579 : Nat).testBit i.val) :=
  Core.mk_realises 579 (dec_true fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (579 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, realises139⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, ?_⟩
    exact Core.mk_realises 579 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact132)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact137)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact140)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact141)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact146))
-- 110000100100001: sum(long-ray, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (T1Space ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (16963 : Nat).testBit i.val) :=
  Core.mk_realises 16963 (dec_true fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_true fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16963 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, realises140⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, ?_⟩
    exact Core.mk_realises 16963 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact147)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact148)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact152)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact153)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact154)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact155)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact156)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact159)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact160)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact161))
-- 111000000100001: sum(appert-space, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (T1Space ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))) ∧ (¬(SequentialSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))) := ⟨fact163, fact165, fact167, fact171, fact172, fact173, fact174, fact178, fact179, fact181, fact182, fact183, fact184, fact188, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)) = (fun i ↦ (16903 : Nat).testBit i.val) :=
  Core.mk_realises 16903 (dec_true fact163) (dec_true fact165) (dec_true fact167) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact178) (dec_false fact179) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact188) (dec_true fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16903 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Appert) ⊕ (OnePoint ℚ)), inferInstance, realises157⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)), inferInstance, ?_⟩
    exact Core.mk_realises 16903 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact163)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact165)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact167)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact171)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact172)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact173)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact174)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact178)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact179)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact181)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact182)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact183)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact184)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact188)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact191))
-- 111000100100001: sum(tight-novak, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (T1Space ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (CountablyCompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ))) ∧ (¬(SequentialSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ))) := ⟨fact192, fact193, fact194, fact195, fact196, fact197, fact199, fact200, fact202, fact203, fact204, fact205, fact207, fact208, fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)) = (fun i ↦ (16967 : Nat).testBit i.val) :=
  Core.mk_realises 16967 (dec_true fact192) (dec_true fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact199) (dec_false fact200) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact207) (dec_false fact208) (dec_true fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16967 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)), inferInstance, realises162⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.TightNovak.Space) ⊕ (OnePoint ℚ)), inferInstance, ?_⟩
    exact Core.mk_realises 16967 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact192)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact193)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact194)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact195)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact196)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact197)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact199)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact200)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact202)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact203)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact204)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact205)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact207)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact208)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact209))
-- 111100100100001: sum(ordinal-fan, tight-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (T1Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(T2Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(SequentialSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))) := ⟨fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)) = (fun i ↦ (16975 : Nat).testBit i.val) :=
  Core.mk_realises 16975 (dec_true fact210) (dec_true fact211) (dec_true fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true fact224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16975 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, realises179⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16975 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact210)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact211)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact212)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact213)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact214)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact215)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact216)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact217)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact218)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact219)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact220)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact221)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact222)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact223)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact224))
-- 111100100110001: sum(ordinal-fan, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (T1Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(T2Space ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact225, fact226, fact227, fact228, fact229, fact8, fact11, fact230, fact20, fact231, fact25, fact27, fact29, fact232, fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (17999 : Nat).testBit i.val) :=
  Core.mk_realises 17999 (dec_true fact225) (dec_true fact226) (dec_true fact227) (dec_true fact228) (dec_false fact229) (dec_false fact8) (dec_true fact11) (dec_false fact230) (dec_false fact20) (dec_true fact231) (dec_true fact25) (dec_false fact27) (dec_false fact29) (dec_false fact232) (dec_true fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17999 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises181⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OrdinalFan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 17999 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact225)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact226)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact227)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact228)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact229)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact230)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact231)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact232)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact33))
-- 111100100111001: ordinal-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (T1Space TopologyByExample.OrdinalFan) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OrdinalFan) ∧ (TopologyByExample.KCSpace TopologyByExample.OrdinalFan) ∧ (TopologyByExample.KCSquare TopologyByExample.OrdinalFan) ∧ (¬(T2Space TopologyByExample.OrdinalFan)) ∧ (¬(CompactSpace TopologyByExample.OrdinalFan)) ∧ (CountablyCompactSpace TopologyByExample.OrdinalFan) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.OrdinalFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.OrdinalFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OrdinalFan) ∧ (SequentialSpace TopologyByExample.OrdinalFan) ∧ (FrechetUrysohnSpace TopologyByExample.OrdinalFan) ∧ (¬(FirstCountableTopology TopologyByExample.OrdinalFan)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OrdinalFan)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.OrdinalFan) := ⟨fact16, fact15, fact14, fact5, fact6, fact7, fact10, fact44, fact19, fact18, fact24, fact23, fact50, fact54, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow (TopologyByExample.OrdinalFan) = (fun i ↦ (20047 : Nat).testBit i.val) :=
  Core.mk_realises 20047 (dec_true fact16) (dec_true fact15) (dec_true fact14) (dec_true fact5) (dec_false fact6) (dec_false fact7) (dec_true fact10) (dec_false fact44) (dec_false fact19) (dec_true fact18) (dec_true fact24) (dec_true fact23) (dec_false fact50) (dec_false fact54) (dec_true fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20047 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OrdinalFan), inferInstance, realises182⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OrdinalFan)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OrdinalFan), inferInstance, ?_⟩
    exact Core.mk_realises 20047 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact16)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact15)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact14)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact18)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact32))
end TopologyByExample.Slices.WeakSeparation.Witnesses
