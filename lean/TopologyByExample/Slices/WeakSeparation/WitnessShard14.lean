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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TightNovak
import TopologyByExample.Spaces.TightNovakSeparation
public import TopologyByExample.Spaces.Torus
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
import TopologyByExample.Theorems.CoordinateCardinalities
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CoverMoreReal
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
import TopologyByExample.Theorems.PointGames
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
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev sp1 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)
private noncomputable abbrev sp2 := (TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp3 := (TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev sp4 := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)
private noncomputable abbrev sp5 := (TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp6 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp7 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)
private noncomputable abbrev sp8 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp9 := (TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp10 := (ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)
private theorem fact0 : ¬(T1Space (sp5)) :=
  propLogic39 _ _ _ Shared03.fact252 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic39 _ _ _ Shared03.fact256 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic39 _ _ _ Shared03.fact242 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic39 _ _ _ Shared03.fact244 («conditional_rule.sum-kc-square» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact4 : ¬(T2Space (sp5)) :=
  propLogic39 _ _ _ Shared03.fact254 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact5 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_countablyParacompactSpace
private theorem fact6 : ¬(CountablyCompactSpace TopologyByExample.ThomasPlank) :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact7 : ¬(CompactSpace TopologyByExample.ThomasPlank) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact8 : ¬(CompactSpace (sp5)) :=
  propLogic40 _ _ _ fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact9 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic40 _ _ _ fact6 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact10 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic39 _ _ _ Shared01.fact137 («conditional_rule.sum-anticompact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact11 : TopologyByExample.EmbedsInWGroup TopologyByExample.ThomasPlank := TopologyByExample.PointGames.thomas
private theorem fact12 : CompletelyRegularSpace TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.ThomasPlank)))
private theorem fact13 : RegularSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ThomasPlank)))
private theorem fact14 : WeaklyLocallyCompactSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.weaklyLocallyCompactSpace
private theorem fact15 : LocallyCompactSpace TopologyByExample.ThomasPlank :=
  propLogic6 _ _ _ fact13 fact14 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact16 : LocallyCompactSpace (sp5) :=
  propLogic38 _ _ _ fact15 Shared03.fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact17 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic39 _ _ _ Shared03.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact18 : FrechetUrysohnSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.frechetUrysohnSpace
private theorem fact19 : SequentialSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ThomasPlank)))
private theorem fact20 : SequentialSpace (sp5) :=
  propLogic38 _ _ _ fact19 Shared03.fact248 («conditional_rule.sum-sequential» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact21 : FrechetUrysohnSpace (sp5) :=
  propLogic38 _ _ _ fact18 Shared03.fact240 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact22 : ¬(FirstCountableTopology TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_firstCountableTopology
private theorem fact23 : ¬(FirstCountableTopology (sp5)) :=
  propLogic40 _ _ _ fact22 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact24 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic39 _ _ _ Shared01.fact153 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact25 : TopologyByExample.CountablyTightSpace TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ThomasPlank)))
private theorem fact26 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic38 _ _ _ fact25 Shared03.fact233 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact27 : ¬(T1Space (sp8)) :=
  propLogic40 _ _ _ Shared00.fact165 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact28 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic40 _ _ _ Shared00.fact171 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact29 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic40 _ _ _ Shared00.fact152 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact30 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic40 _ _ _ Shared00.fact153 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact31 : ¬(T2Space (sp8)) :=
  propLogic40 _ _ _ Shared00.fact170 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact32 : ¬(CompactSpace (sp8)) :=
  propLogic40 _ _ _ Shared00.fact140 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact33 : ¬(CountablyCompactSpace (sp8)) :=
  propLogic40 _ _ _ Shared00.fact144 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact34 : ¬(AlexandrovDiscrete TopologyByExample.ThomasPlank) :=
  propLogic2 _ _ fact22 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact35 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.ThomasPlank) :=
  propLogic58 _ _ _ fact14 fact34 (fun _ _ ↦ «conditional_rule.anticompact-weakly-locally-compact-implies-alexandrov» (X := (TopologyByExample.ThomasPlank)))
private theorem fact36 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic39 _ _ _ fact35 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact37 : LocallyCompactSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact157 fact15 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact38 : TotallySeparatedSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.totallySeparatedSpace
private theorem fact39 : T2Space TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact40 : TopologyByExample.KCSpace TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ThomasPlank)))
private theorem fact41 : TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact42 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact139 fact41 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact43 : SequentialSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact159 fact19 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact44 : FrechetUrysohnSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact148 fact18 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact45 : ¬(FirstCountableTopology (sp8)) :=
  propLogic39 _ _ _ fact22 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact46 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic40 _ _ _ Shared00.fact164 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact47 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact143 fact25 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact48 : ¬(T1Space (sp2)) :=
  propLogic39 _ _ _ Shared03.fact252 («conditional_rule.sum-t1» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact49 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic39 _ _ _ Shared03.fact256 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic39 _ _ _ Shared03.fact242 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact51 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic39 _ _ _ Shared03.fact244 («conditional_rule.sum-kc-square» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(T2Space (sp2)) :=
  propLogic39 _ _ _ Shared03.fact254 («conditional_rule.sum-t2» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact53 : ¬(CompactSpace (sp2)) :=
  propLogic40 _ _ _ Shared00.fact194 («conditional_rule.sum-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact54 : CountablyCompactSpace (sp2) :=
  propLogic38 _ _ _ Shared00.fact196 Shared03.fact236 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact55 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic39 _ _ _ Shared01.fact137 («conditional_rule.sum-anticompact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact56 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic40 _ _ _ Shared00.fact206 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic39 _ _ _ Shared03.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact58 : ¬(SequentialSpace (sp2)) :=
  propLogic40 _ _ _ Shared00.fact208 («conditional_rule.sum-sequential» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact59 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic40 _ _ _ Shared00.fact202 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact60 : ¬(FirstCountableTopology (sp2)) :=
  propLogic40 _ _ _ Shared00.fact199 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact61 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic39 _ _ _ Shared01.fact153 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact62 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic38 _ _ _ Shared00.fact195 Shared03.fact233 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact63 : ¬(T1Space (sp1)) :=
  propLogic66 _ _ _ Shared03.fact86 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact64 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic66 _ _ _ Shared03.fact89 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact65 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic66 _ _ _ Shared03.fact68 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact66 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic66 _ _ _ Shared03.fact73 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact67 : ¬(T2Space (sp1)) :=
  propLogic66 _ _ _ Shared03.fact87 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact68 : ¬(CompactSpace (sp1)) :=
  propLogic65 _ _ _ Shared00.fact194 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact69 : CountablyCompactSpace (sp1) :=
  propLogic67 _ _ _ Shared03.fact54 Shared00.fact196 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact70 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic66 _ _ _ Shared03.fact37 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact71 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic65 _ _ _ Shared00.fact206 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact72 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic67 _ _ _ Shared03.fact38 Shared00.fact192 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact73 : ¬(SequentialSpace (sp1)) :=
  propLogic65 _ _ _ Shared00.fact208 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact74 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic65 _ _ _ Shared00.fact202 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact75 : ¬(FirstCountableTopology (sp1)) :=
  propLogic65 _ _ _ Shared00.fact199 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact76 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic66 _ _ _ Shared03.fact83 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact77 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic67 _ _ _ Shared03.fact51 Shared00.fact195 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact78 : T1Space TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact79 : T1Space (sp6) :=
  propLogic67 _ _ _ Shared02.fact216 fact78 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact80 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic66 _ _ _ Shared02.fact218 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact81 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic66 _ _ _ Shared02.fact208 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact82 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic66 _ _ _ Shared02.fact209 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact83 : ¬(T2Space (sp6)) :=
  propLogic66 _ _ _ Shared02.fact217 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact84 : ¬(CompactSpace (sp6)) :=
  propLogic65 _ _ _ fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact85 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic65 _ _ _ fact6 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact86 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic66 _ _ _ Shared02.fact199 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact87 : LocallyCompactSpace (sp6) :=
  propLogic67 _ _ _ Shared02.fact210 fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact88 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic66 _ _ _ Shared02.fact198 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact89 : SequentialSpace (sp6) :=
  propLogic67 _ _ _ Shared02.fact212 fact19 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact90 : FrechetUrysohnSpace (sp6) :=
  propLogic67 _ _ _ Shared02.fact207 fact18 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact91 : ¬(FirstCountableTopology (sp6)) :=
  propLogic65 _ _ _ fact22 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact92 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic66 _ _ _ Shared02.fact215 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact93 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic67 _ _ _ Shared02.fact204 fact25 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.ThomasPlank)))
private theorem fact94 : T1Space (sp9) :=
  propLogic38 _ _ _ fact78 Shared02.fact193 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact95 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp9)) :=
  propLogic39 _ _ _ Shared02.fact196 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact96 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic39 _ _ _ Shared02.fact177 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact97 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic39 _ _ _ Shared02.fact180 («conditional_rule.sum-kc-square» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact98 : ¬(T2Space (sp9)) :=
  propLogic39 _ _ _ Shared02.fact179 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact99 : ¬(CompactSpace (sp9)) :=
  propLogic40 _ _ _ fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact100 : ¬(CountablyCompactSpace (sp9)) :=
  propLogic40 _ _ _ fact6 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact101 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic39 _ _ _ Shared01.fact33 («conditional_rule.sum-anticompact» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact102 : LocallyCompactSpace (sp9) :=
  propLogic38 _ _ _ fact15 Shared02.fact188 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact103 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic38 _ _ _ fact41 Shared02.fact156 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact104 : SequentialSpace (sp9) :=
  propLogic38 _ _ _ fact19 Shared02.fact190 («conditional_rule.sum-sequential» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact105 : FrechetUrysohnSpace (sp9) :=
  propLogic38 _ _ _ fact18 Shared02.fact174 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact106 : ¬(FirstCountableTopology (sp9)) :=
  propLogic40 _ _ _ fact22 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact107 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic39 _ _ _ Shared01.fact49 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact108 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic38 _ _ _ fact25 Shared02.fact166 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ThomasPlank)) (Y := (CofiniteTopology ℕ)))
private theorem fact109 : T1Space (sp4) :=
  propLogic67 _ _ _ Shared01.fact66 Shared00.fact209 («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact110 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic66 _ _ _ Shared01.fact68 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact111 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic66 _ _ _ Shared01.fact62 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact112 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic66 _ _ _ Shared01.fact63 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact113 : ¬(T2Space (sp4)) :=
  propLogic66 _ _ _ Shared01.fact67 («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact114 : ¬(CompactSpace (sp4)) :=
  propLogic65 _ _ _ Shared00.fact194 («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact115 : CountablyCompactSpace (sp4) :=
  propLogic67 _ _ _ Shared01.fact56 Shared00.fact196 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact116 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic66 _ _ _ Shared01.fact51 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact117 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic66 _ _ _ Shared01.fact58 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact118 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic66 _ _ _ Shared01.fact50 («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact119 : ¬(SequentialSpace (sp4)) :=
  propLogic65 _ _ _ Shared00.fact208 («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact120 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic65 _ _ _ Shared00.fact202 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact121 : ¬(FirstCountableTopology (sp4)) :=
  propLogic65 _ _ _ Shared00.fact199 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact122 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic66 _ _ _ Shared01.fact65 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact123 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic67 _ _ _ Shared01.fact55 Shared00.fact195 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact124 : T1Space (sp3) :=
  propLogic38 _ _ _ Shared00.fact209 Shared02.fact21 («conditional_rule.sum-t1» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact125 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic39 _ _ _ Shared02.fact22 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact126 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic39 _ _ _ Shared02.fact23 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact127 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic39 _ _ _ Shared02.fact33 («conditional_rule.sum-kc-square» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact128 : ¬(T2Space (sp3)) :=
  propLogic39 _ _ _ Shared02.fact37 («conditional_rule.sum-t2» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact129 : ¬(CompactSpace (sp3)) :=
  propLogic40 _ _ _ Shared00.fact194 («conditional_rule.sum-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact130 : CountablyCompactSpace (sp3) :=
  propLogic38 _ _ _ Shared00.fact196 Shared02.fact30 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact131 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic39 _ _ _ Shared02.fact24 («conditional_rule.sum-anticompact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact132 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic39 _ _ _ Shared02.fact34 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact133 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic38 _ _ _ Shared00.fact192 Shared02.fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact134 : ¬(SequentialSpace (sp3)) :=
  propLogic40 _ _ _ Shared00.fact208 («conditional_rule.sum-sequential» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact135 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic40 _ _ _ Shared00.fact202 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact136 : ¬(FirstCountableTopology (sp3)) :=
  propLogic40 _ _ _ Shared00.fact199 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact137 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic39 _ _ _ Shared02.fact36 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact138 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic38 _ _ _ Shared00.fact195 Shared02.fact29 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.TightNovak.Space)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact139 : T1Space (sp0) :=
  propLogic72 _ _ _ Shared02.fact216 Shared03.fact227 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact140 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic73 _ _ _ Shared02.fact218 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact141 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic73 _ _ _ Shared02.fact208 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact142 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic73 _ _ _ Shared02.fact209 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact143 : ¬(T2Space (sp0)) :=
  propLogic73 _ _ _ Shared02.fact217 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact144 : ¬(CompactSpace (sp0)) :=
  propLogic74 _ _ _ Shared03.fact219 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact145 : CountablyCompactSpace (sp0) :=
  propLogic72 _ _ _ Shared02.fact205 Shared03.fact221 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact146 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic74 _ _ _ Shared03.fact217 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact147 : LocallyCompactSpace (sp0) :=
  propLogic72 _ _ _ Shared02.fact210 Shared03.fact224 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact148 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic73 _ _ _ Shared02.fact198 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact149 : SequentialSpace (sp0) :=
  propLogic72 _ _ _ Shared02.fact212 Shared03.fact225 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact150 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic74 _ _ _ Shared03.fact223 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact151 : ¬(FirstCountableTopology (sp0)) :=
  propLogic74 _ _ _ Shared03.fact222 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact152 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic74 _ _ _ Shared03.fact226 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact153 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic72 _ _ _ Shared02.fact204 Shared03.fact220 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact154 : T1Space (sp7) :=
  propLogic67 _ _ _ Shared03.fact155 Shared02.fact216 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact155 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic65 _ _ _ Shared02.fact218 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact156 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic65 _ _ _ Shared02.fact208 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact157 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic65 _ _ _ Shared02.fact209 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact158 : ¬(T2Space (sp7)) :=
  propLogic65 _ _ _ Shared02.fact217 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact159 : ¬(CompactSpace (sp7)) :=
  propLogic66 _ _ _ Shared03.fact136 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact160 : CountablyCompactSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact149 Shared02.fact205 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact161 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic66 _ _ _ Shared03.fact138 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact162 : LocallyCompactSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact153 Shared02.fact210 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact163 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic65 _ _ _ Shared02.fact198 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact164 : SequentialSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact147 Shared02.fact212 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact165 : FrechetUrysohnSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact146 Shared02.fact207 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact166 : FirstCountableTopology (sp7) :=
  propLogic67 _ _ _ Shared03.fact145 Shared02.fact206 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact167 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic66 _ _ _ Shared03.fact154 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact168 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact148 Shared02.fact204 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.Telophase)))
private theorem fact169 : T1Space (sp10) :=
  propLogic38 _ _ _ Shared01.fact131 Shared00.fact209 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact170 : TopologyByExample.UniqueSequentialLimitsSpace (sp10) :=
  propLogic38 _ _ _ Shared01.fact134 Shared00.fact210 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact171 : TopologyByExample.KCSpace (sp10) :=
  propLogic38 _ _ _ Shared01.fact104 Shared00.fact203 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact172 : TopologyByExample.KCSquare (sp10) :=
  propLogic38 _ _ _ Shared01.fact124 Shared00.fact204 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact173 : T2Space (sp10) :=
  propLogic38 _ _ _ Shared01.fact103 Shared00.fact197 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact174 : ¬(CompactSpace (sp10)) :=
  propLogic40 _ _ _ Shared01.fact107 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact175 : ¬(CountablyCompactSpace (sp10)) :=
  propLogic40 _ _ _ Shared01.fact116 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact176 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic40 _ _ _ Shared01.fact100 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact177 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic39 _ _ _ Shared00.fact206 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact178 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic38 _ _ _ Shared01.fact105 Shared00.fact192 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact179 : ¬(SequentialSpace (sp10)) :=
  propLogic39 _ _ _ Shared00.fact208 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact180 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic39 _ _ _ Shared00.fact202 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact181 : ¬(FirstCountableTopology (sp10)) :=
  propLogic39 _ _ _ Shared00.fact199 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact182 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic40 _ _ _ Shared01.fact129 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact183 : TopologyByExample.CountablyTightSpace (sp10) :=
  propLogic38 _ _ _ Shared01.fact112 Shared00.fact195 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact184 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.ThomasPlank)))
private theorem fact185 : TopologyByExample.KCSquare TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.ThomasPlank)))
private theorem fact186 : Cardinal.mk TopologyByExample.ThomasPlank = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.thomasPlank
private theorem fact187 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.ThomasPlank) := TopologyByExample.CoverMore.thomas
private theorem fact188 : ¬(DiscreteTopology TopologyByExample.ThomasPlank) :=
  propLogic14 _ _ _ fact186 fact187 (fun _ h2 ↦ «conditional_rule.discrete-cardinality-c-implies-realcompact» (X := (TopologyByExample.ThomasPlank)) (h2 := h2))
private theorem fact189 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ _ fact18 fact188 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.ThomasPlank)))
private theorem fact190 : ExtremallyDisconnected TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.extremallyDisconnected
private theorem fact191 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TightNovak.Space :=
  propLogic17 _ _ _ fact190 Shared00.fact197 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TightNovak.Space)))
private theorem fact192 : FirstCountableTopology Circle :=
  propLogic0 _ _ Shared01.fact22 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
private theorem fact193 : SequentialSpace (Circle × Circle) :=
  propLogic89 _ _ _ _ _ Shared01.fact14 Shared01.fact23 fact192 Shared01.fact18 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact194 : FirstCountableTopology (Circle × Circle) :=
  propLogic45 _ _ fact192 fact192 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact195 : FrechetUrysohnSpace (Circle × Circle) :=
  propLogic1 _ _ fact194 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle × Circle)))
-- 000000001011001: sum(thomas-plank, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FrechetUrysohnSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact0, fact1, fact2, fact3, fact4, fact8, fact9, fact10, fact16, fact17, fact20, fact21, fact23, fact24, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (19712 : Nat).testBit i.val) :=
  Core.mk_realises 19712 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact16) (dec_false fact17) (dec_true fact20) (dec_true fact21) (dec_false fact23) (dec_false fact24) (dec_true fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19712 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises13⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ThomasPlank) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 19712 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact26))
-- 000000001111001: sum(odd-even, thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))) ∧ (FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))) := ⟨fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact36, fact37, fact42, fact43, fact44, fact45, fact46, fact47⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)) = (fun i ↦ (20224 : Nat).testBit i.val) :=
  Core.mk_realises 20224 (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact36) (dec_true fact37) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_true fact47)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20224 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)), inferInstance, realises18⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ThomasPlank)), inferInstance, ?_⟩
    exact Core.mk_realises 20224 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact37)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact47))
-- 000000100000001: sum(tight-novak, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(T1Space ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CountablyCompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SequentialSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (16448 : Nat).testBit i.val) :=
  Core.mk_realises 16448 (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16448 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises24⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 16448 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact62))
-- 000000100100001: sum(either-or, tight-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space))) := ⟨fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)) = (fun i ↦ (16960 : Nat).testBit i.val) :=
  Core.mk_realises 16960 (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_true fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16960 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, realises29⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16960 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact77))
-- 100000001011001: sum(telophase, thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))) ∧ (FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))) := ⟨fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)) = (fun i ↦ (19713 : Nat).testBit i.val) :=
  Core.mk_realises 19713 (dec_true fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_true fact87) (dec_false fact88) (dec_true fact89) (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_true fact93)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19713 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)), inferInstance, realises79⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.ThomasPlank)), inferInstance, ?_⟩
    exact Core.mk_realises 19713 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact86)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact89)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact93))
-- 100000001111001: sum(thomas-plank, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (T1Space ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))) := ⟨fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (20225 : Nat).testBit i.val) :=
  Core.mk_realises 20225 (dec_true fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true fact102) (dec_true fact103) (dec_true fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_true fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20225 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)), inferInstance, realises84⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ThomasPlank) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 20225 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact104)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact108))
-- 100000100000001: sum(multi-fan, tight-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space))) := ⟨fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)) = (fun i ↦ (16449 : Nat).testBit i.val) :=
  Core.mk_realises 16449 (dec_true fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16449 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, realises87⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16449 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact114)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact123))
-- 100000100100001: sum(tight-novak, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (T1Space ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (CountablyCompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(SequentialSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan))) := ⟨fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (16961 : Nat).testBit i.val) :=
  Core.mk_realises 16961 (dec_true fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true fact138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16961 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises92⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.TightNovak.Space) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 16961 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact129)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact132)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact137)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact138))
-- 100000101010001: sum(telophase, sum(long-ray, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (T1Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17729 : Nat).testBit i.val) :=
  Core.mk_realises 17729 (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_true fact145) (dec_false fact146) (dec_true fact147) (dec_false fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_true fact153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17729 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises98⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17729 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact141)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact144)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact146)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact147)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact148)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact152)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact153))
-- 100000101011101: sum(long-ray, telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))) := ⟨fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)) = (fun i ↦ (23873 : Nat).testBit i.val) :=
  Core.mk_realises 23873 (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_true fact160) (dec_false fact161) (dec_true fact162) (dec_false fact163) (dec_true fact164) (dec_true fact165) (dec_true fact166) (dec_false fact167) (dec_true fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23873 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)), inferInstance, realises100⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.Telophase)), inferInstance, ?_⟩
    exact Core.mk_realises 23873 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact154)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact155)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact156)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact159)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact160)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact161)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact162)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact163)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact164)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact165)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact166)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact167)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact168))
-- 111110000100001: sum(plane, tight-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))) := ⟨fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)) = (fun i ↦ (16927 : Nat).testBit i.val) :=
  Core.mk_realises 16927 (dec_true fact169) (dec_true fact170) (dec_true fact171) (dec_true fact172) (dec_true fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_true fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_true fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16927 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, realises186⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16927 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact169)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact170)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact171)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact172)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact173)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact174)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact175)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact176)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact177)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact178)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact179)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact180)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact181)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact182)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact183))
-- 111110001111001: thomas-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (T1Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.KCSquare TopologyByExample.ThomasPlank) ∧ (T2Space TopologyByExample.ThomasPlank) ∧ (¬(CompactSpace TopologyByExample.ThomasPlank)) ∧ (¬(CountablyCompactSpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.ThomasPlank)) ∧ (LocallyCompactSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank) ∧ (SequentialSpace TopologyByExample.ThomasPlank) ∧ (FrechetUrysohnSpace TopologyByExample.ThomasPlank) ∧ (¬(FirstCountableTopology TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ThomasPlank)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ThomasPlank) := ⟨fact78, fact184, fact40, fact185, fact39, fact7, fact6, fact35, fact15, fact41, fact19, fact18, fact22, fact189, fact25⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.ThomasPlank) = (fun i ↦ (20255 : Nat).testBit i.val) :=
  Core.mk_realises 20255 (dec_true fact78) (dec_true fact184) (dec_true fact40) (dec_true fact185) (dec_true fact39) (dec_false fact7) (dec_false fact6) (dec_false fact35) (dec_true fact15) (dec_true fact41) (dec_true fact19) (dec_true fact18) (dec_false fact22) (dec_false fact189) (dec_true fact25)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20255 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ThomasPlank), inferInstance, realises194⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ThomasPlank)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ThomasPlank), inferInstance, ?_⟩
    exact Core.mk_realises 20255 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact78)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact184)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact185)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact15)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact41)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact189)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact25))
-- 111110110100011: tight-novak
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (T1Space TopologyByExample.TightNovak.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.TightNovak.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.TightNovak.Space) ∧ (TopologyByExample.KCSquare TopologyByExample.TightNovak.Space) ∧ (T2Space TopologyByExample.TightNovak.Space) ∧ (¬(CompactSpace TopologyByExample.TightNovak.Space)) ∧ (CountablyCompactSpace TopologyByExample.TightNovak.Space) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.TightNovak.Space) ∧ (¬(LocallyCompactSpace TopologyByExample.TightNovak.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.TightNovak.Space) ∧ (¬(SequentialSpace TopologyByExample.TightNovak.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.TightNovak.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.TightNovak.Space)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TightNovak.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.TightNovak.Space) := ⟨Shared00.fact209, Shared00.fact210, Shared00.fact203, Shared00.fact204, Shared00.fact197, Shared00.fact194, Shared00.fact196, Shared00.fact190, Shared00.fact206, Shared00.fact192, Shared00.fact208, Shared00.fact202, Shared00.fact199, fact191, Shared00.fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow (TopologyByExample.TightNovak.Space) = (fun i ↦ (25311 : Nat).testBit i.val) :=
  Core.mk_realises 25311 (dec_true Shared00.fact209) (dec_true Shared00.fact210) (dec_true Shared00.fact203) (dec_true Shared00.fact204) (dec_true Shared00.fact197) (dec_false Shared00.fact194) (dec_true Shared00.fact196) (dec_true Shared00.fact190) (dec_false Shared00.fact206) (dec_true Shared00.fact192) (dec_false Shared00.fact208) (dec_false Shared00.fact202) (dec_false Shared00.fact199) (dec_true fact191) (dec_true Shared00.fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (25311 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.TightNovak.Space), inferInstance, realises211⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.TightNovak.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.TightNovak.Space), inferInstance, ?_⟩
    exact Core.mk_realises 25311 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact209)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.fact210)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared00.fact203)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared00.fact204)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared00.fact197)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact194)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact196)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact190)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact206)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.fact192)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact208)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact202)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared00.fact199)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact191)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.fact195))
-- 111111101111101: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness216 : (T1Space (Circle × Circle)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (Circle × Circle)) ∧ (TopologyByExample.KCSpace (Circle × Circle)) ∧ (TopologyByExample.KCSquare (Circle × Circle)) ∧ (T2Space (Circle × Circle)) ∧ (CompactSpace (Circle × Circle)) ∧ (CountablyCompactSpace (Circle × Circle)) ∧ (¬(TopologyByExample.AnticompactSpace (Circle × Circle))) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (TopologyByExample.CoherentSpace (Circle × Circle)) ∧ (SequentialSpace (Circle × Circle)) ∧ (FrechetUrysohnSpace (Circle × Circle)) ∧ (FirstCountableTopology (Circle × Circle)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace (Circle × Circle)) := ⟨Shared00.fact236, Shared00.fact239, Shared00.fact219, Shared00.fact228, Shared00.fact218, Shared00.fact221, Shared00.fact227, Shared00.fact215, Shared00.fact230, Shared00.fact220, fact193, fact195, fact194, Shared00.fact234, Shared00.fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises216 : Core.studyRow (Circle × Circle) = (fun i ↦ (24447 : Nat).testBit i.val) :=
  Core.mk_realises 24447 (dec_true Shared00.fact236) (dec_true Shared00.fact239) (dec_true Shared00.fact219) (dec_true Shared00.fact228) (dec_true Shared00.fact218) (dec_true Shared00.fact221) (dec_true Shared00.fact227) (dec_false Shared00.fact215) (dec_true Shared00.fact230) (dec_true Shared00.fact220) (dec_true fact193) (dec_true fact195) (dec_true fact194) (dec_false Shared00.fact234) (dec_true Shared00.fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24447 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × Circle), inferInstance, realises216⟩
  | let smallEquiv := (equivShrink.{0} (Circle × Circle)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × Circle), inferInstance, ?_⟩
    exact Core.mk_realises 24447 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact236)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.fact239)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared00.fact219)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared00.fact228)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared00.fact218)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact221)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact227)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact215)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact230)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.fact220)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact193)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact195)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact194)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact234)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.fact225))
end TopologyByExample.Slices.WeakSeparation.Witnesses
