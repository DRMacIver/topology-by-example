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
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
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
Generated witness proof shard 08 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp1 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)
private noncomputable abbrev sp2 := (TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev sp3 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))
private noncomputable abbrev sp4 := (TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp5 := (TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp6 := (TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp7 := (TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)
private noncomputable abbrev sp8 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)
private noncomputable abbrev sp9 := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)
private noncomputable abbrev sp10 := (TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp11 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)
private theorem fact0 : ¬(T1Space (sp0)) :=
  propLogic76 _ _ _ Shared01.fact196 («conditional_rule.sum-t1» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic75 _ _ _ Shared02.fact130 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic75 _ _ _ Shared02.fact124 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic75 _ _ _ Shared02.fact126 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact4 : ¬(T2Space (sp0)) :=
  propLogic75 _ _ _ Shared02.fact125 («conditional_rule.sum-t2» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact5 : ¬(CompactSpace (sp0)) :=
  propLogic76 _ _ _ Shared01.fact172 («conditional_rule.sum-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact6 : CountablyCompactSpace (sp0) :=
  propLogic74 _ _ _ Shared02.fact118 Shared01.fact179 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic75 _ _ _ Shared02.fact112 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact8 : LocallyCompactSpace (sp0) :=
  propLogic74 _ _ _ Shared02.fact127 Shared01.fact189 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact9 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic76 _ _ _ Shared01.fact171 («conditional_rule.sum-coherent» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact10 : ¬(SequentialSpace (sp0)) :=
  propLogic75 _ _ _ Shared02.fact109 («conditional_rule.sum-sequential» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact11 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic75 _ _ _ Shared02.fact121 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact12 : ¬(FirstCountableTopology (sp0)) :=
  propLogic75 _ _ _ Shared02.fact122 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic75 _ _ _ Shared02.fact129 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact14 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic74 _ _ _ Shared02.fact117 Shared01.fact176 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact15 : ¬(T1Space (sp5)) :=
  propLogic56 _ _ _ Shared03.fact163 («conditional_rule.sum-t1» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact16 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact130 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact17 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact124 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact18 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic57 _ _ _ Shared02.fact126 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact19 : ¬(T2Space (sp5)) :=
  propLogic57 _ _ _ Shared02.fact125 («conditional_rule.sum-t2» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact20 : CompactSpace (sp5) :=
  propLogic58 _ _ _ Shared02.fact107 Shared03.fact145 («conditional_rule.sum-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact21 : CountablyCompactSpace (sp5) :=
  propLogic58 _ _ _ Shared02.fact118 Shared03.fact150 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact22 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact112 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact23 : LocallyCompactSpace (sp5) :=
  propLogic58 _ _ _ Shared02.fact127 Shared03.fact156 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact24 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic56 _ _ _ Shared03.fact143 («conditional_rule.sum-coherent» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact25 : ¬(SequentialSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact109 («conditional_rule.sum-sequential» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact26 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact121 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact27 : ¬(FirstCountableTopology (sp5)) :=
  propLogic57 _ _ _ Shared02.fact122 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact28 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact129 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact29 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic58 _ _ _ Shared02.fact117 Shared03.fact149 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact30 : ¬(T1Space (sp1)) :=
  propLogic43 _ _ _ Shared03.fact186 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact31 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic43 _ _ _ Shared02.fact104 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic43 _ _ _ Shared02.fact87 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact33 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic43 _ _ _ Shared02.fact91 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact34 : ¬(T2Space (sp1)) :=
  propLogic43 _ _ _ Shared02.fact103 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact35 : CompactSpace (sp1) :=
  propLogic41 _ _ _ Shared03.fact167 Shared02.fact107 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact36 : CountablyCompactSpace (sp1) :=
  propLogic41 _ _ _ Shared03.fact177 Shared02.fact118 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact37 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic43 _ _ _ Shared02.fact59 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact38 : LocallyCompactSpace (sp1) :=
  propLogic41 _ _ _ Shared02.fact95 Shared02.fact127 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact39 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic41 _ _ _ Shared02.fact60 Shared02.fact113 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact40 : ¬(SequentialSpace (sp1)) :=
  propLogic55 _ _ _ Shared02.fact109 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact41 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic55 _ _ _ Shared02.fact121 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact42 : ¬(FirstCountableTopology (sp1)) :=
  propLogic55 _ _ _ Shared02.fact122 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact43 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic43 _ _ _ Shared02.fact101 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact44 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic41 _ _ _ Shared03.fact174 Shared02.fact117 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact45 : T1Space (sp6) :=
  propLogic41 _ _ _ Shared02.fact105 Shared00.fact227 («conditional_rule.sum-t1» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))
private theorem fact46 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic43 _ _ _ Shared02.fact130 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))
private theorem fact47 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic43 _ _ _ Shared02.fact124 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))
private theorem fact48 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic43 _ _ _ Shared02.fact126 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))
private theorem fact49 : ¬(T2Space (sp6)) :=
  propLogic43 _ _ _ Shared02.fact125 («conditional_rule.sum-t2» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))
private theorem fact50 : ¬(CompactSpace (sp6)) :=
  propLogic55 _ _ _ Shared00.fact202 («conditional_rule.sum-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))
private theorem fact51 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic55 _ _ _ Shared00.fact216 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))
private theorem fact52 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic43 _ _ _ Shared02.fact112 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))
private theorem fact53 : LocallyCompactSpace (sp6) :=
  propLogic41 _ _ _ Shared02.fact127 Shared00.fact223 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))
private theorem fact54 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic41 _ _ _ Shared02.fact113 Shared00.fact198 («conditional_rule.sum-coherent» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))
private theorem fact55 : ¬(SequentialSpace (sp6)) :=
  propLogic43 _ _ _ Shared02.fact109 («conditional_rule.sum-sequential» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))
private theorem fact56 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic43 _ _ _ Shared02.fact121 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))
private theorem fact57 : ¬(FirstCountableTopology (sp6)) :=
  propLogic43 _ _ _ Shared02.fact122 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))
private theorem fact58 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic43 _ _ _ Shared02.fact129 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))
private theorem fact59 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic41 _ _ _ Shared02.fact117 Shared00.fact211 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))
private theorem fact60 : T1Space (sp2) :=
  propLogic74 _ _ _ Shared03.fact122 Shared02.fact251 («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact61 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic75 _ _ _ Shared03.fact124 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact62 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic75 _ _ _ Shared03.fact118 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact63 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic75 _ _ _ Shared03.fact119 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact64 : ¬(T2Space (sp2)) :=
  propLogic75 _ _ _ Shared03.fact123 («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact65 : ¬(CompactSpace (sp2)) :=
  propLogic76 _ _ _ Shared02.fact229 («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact66 : CountablyCompactSpace (sp2) :=
  propLogic74 _ _ _ Shared03.fact112 Shared02.fact234 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact67 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic75 _ _ _ Shared03.fact107 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact68 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic75 _ _ _ Shared03.fact114 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact69 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic75 _ _ _ Shared03.fact106 («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact70 : SequentialSpace (sp2) :=
  propLogic74 _ _ _ Shared03.fact120 Shared02.fact243 («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact71 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic76 _ _ _ Shared02.fact238 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact72 : ¬(FirstCountableTopology (sp2)) :=
  propLogic76 _ _ _ Shared02.fact237 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact73 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic75 _ _ _ Shared03.fact121 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact74 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic74 _ _ _ Shared03.fact111 Shared02.fact232 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact75 : T1Space (sp11) :=
  propLogic58 _ _ _ Shared02.fact213 Shared03.fact122 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact76 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp11)) :=
  propLogic56 _ _ _ Shared03.fact124 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact77 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic56 _ _ _ Shared03.fact118 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact78 : ¬(TopologyByExample.KCSquare (sp11)) :=
  propLogic56 _ _ _ Shared03.fact119 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact79 : ¬(T2Space (sp11)) :=
  propLogic56 _ _ _ Shared03.fact123 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact80 : ¬(CompactSpace (sp11)) :=
  propLogic57 _ _ _ Shared02.fact181 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact81 : CountablyCompactSpace (sp11) :=
  propLogic58 _ _ _ Shared02.fact192 Shared03.fact112 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact82 : ¬(TopologyByExample.AnticompactSpace (sp11)) :=
  propLogic57 _ _ _ Shared01.fact99 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact83 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic56 _ _ _ Shared03.fact114 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact84 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic56 _ _ _ Shared03.fact106 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact85 : SequentialSpace (sp11) :=
  propLogic58 _ _ _ Shared02.fact185 Shared03.fact120 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact86 : FrechetUrysohnSpace (sp11) :=
  propLogic58 _ _ _ Shared02.fact184 Shared03.fact117 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact87 : FirstCountableTopology (sp11) :=
  propLogic58 _ _ _ Shared02.fact183 Shared03.fact113 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact88 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp11)) :=
  propLogic57 _ _ _ Shared01.fact113 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact89 : TopologyByExample.CountablyTightSpace (sp11) :=
  propLogic58 _ _ _ Shared02.fact186 Shared03.fact111 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.MultiFan)))
private theorem fact90 : T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)) :=
  propLogic58 _ _ _ Shared02.fact213 Shared02.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact91 : T1Space (sp3) :=
  propLogic74 _ _ _ Shared00.fact246 fact90 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact92 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogic56 _ _ _ Shared02.fact130 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact93 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic76 _ _ _ fact92 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact94 : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogic56 _ _ _ Shared02.fact124 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact95 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic76 _ _ _ fact94 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact96 : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogic56 _ _ _ Shared02.fact126 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact97 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic76 _ _ _ fact96 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact98 : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogic56 _ _ _ Shared02.fact125 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact99 : ¬(T2Space (sp3)) :=
  propLogic76 _ _ _ fact98 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact100 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogic57 _ _ _ Shared02.fact181 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact101 : ¬(CompactSpace (sp3)) :=
  propLogic76 _ _ _ fact100 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact102 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)) :=
  propLogic58 _ _ _ Shared02.fact192 Shared02.fact118 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact103 : CountablyCompactSpace (sp3) :=
  propLogic74 _ _ _ Shared00.fact235 fact102 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact104 : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogic57 _ _ _ Shared01.fact99 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact105 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic76 _ _ _ fact104 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact106 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)) :=
  propLogic58 _ _ _ Shared02.fact207 Shared02.fact127 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact107 : LocallyCompactSpace (sp3) :=
  propLogic74 _ _ _ Shared00.fact240 fact106 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact108 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic75 _ _ _ Shared00.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact109 : ¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogic56 _ _ _ Shared02.fact109 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact110 : ¬(SequentialSpace (sp3)) :=
  propLogic76 _ _ _ fact109 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact111 : ¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogic56 _ _ _ Shared02.fact121 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact112 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic76 _ _ _ fact111 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact113 : ¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogic56 _ _ _ Shared02.fact122 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact114 : ¬(FirstCountableTopology (sp3)) :=
  propLogic76 _ _ _ fact113 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact115 : ¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) :=
  propLogic57 _ _ _ Shared01.fact113 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact116 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic76 _ _ _ fact115 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact117 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)) :=
  propLogic58 _ _ _ Shared02.fact186 Shared02.fact117 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact118 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic74 _ _ _ Shared00.fact234 fact117 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))
private theorem fact119 : T1Space (sp4) :=
  propLogic74 _ _ _ Shared02.fact105 Shared02.fact215 («conditional_rule.sum-t1» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact120 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic75 _ _ _ Shared02.fact130 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact121 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic75 _ _ _ Shared02.fact124 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact122 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic75 _ _ _ Shared02.fact126 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact123 : ¬(T2Space (sp4)) :=
  propLogic75 _ _ _ Shared02.fact125 («conditional_rule.sum-t2» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact124 : ¬(CompactSpace (sp4)) :=
  propLogic76 _ _ _ Shared02.fact182 («conditional_rule.sum-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact125 : CountablyCompactSpace (sp4) :=
  propLogic74 _ _ _ Shared02.fact118 Shared02.fact195 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact126 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic75 _ _ _ Shared02.fact112 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact127 : LocallyCompactSpace (sp4) :=
  propLogic74 _ _ _ Shared02.fact127 Shared02.fact210 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact128 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic74 _ _ _ Shared02.fact113 Shared02.fact180 («conditional_rule.sum-coherent» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact129 : ¬(SequentialSpace (sp4)) :=
  propLogic75 _ _ _ Shared02.fact109 («conditional_rule.sum-sequential» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact130 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic75 _ _ _ Shared02.fact121 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact131 : ¬(FirstCountableTopology (sp4)) :=
  propLogic75 _ _ _ Shared02.fact122 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact132 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic75 _ _ _ Shared02.fact129 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact133 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic74 _ _ _ Shared02.fact117 Shared02.fact190 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact134 : T1Space (sp9) :=
  propLogic58 _ _ _ Shared03.fact122 Shared02.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact135 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp9)) :=
  propLogic57 _ _ _ Shared03.fact124 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact136 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic57 _ _ _ Shared03.fact118 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact137 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic57 _ _ _ Shared03.fact119 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact138 : ¬(T2Space (sp9)) :=
  propLogic57 _ _ _ Shared03.fact123 («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact139 : CompactSpace (sp9) :=
  propLogic58 _ _ _ Shared03.fact108 Shared02.fact107 («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact140 : CountablyCompactSpace (sp9) :=
  propLogic58 _ _ _ Shared03.fact112 Shared02.fact118 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact141 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic57 _ _ _ Shared03.fact107 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact142 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic57 _ _ _ Shared03.fact114 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact143 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic57 _ _ _ Shared03.fact106 («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact144 : ¬(SequentialSpace (sp9)) :=
  propLogic56 _ _ _ Shared02.fact109 («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact145 : ¬(FrechetUrysohnSpace (sp9)) :=
  propLogic56 _ _ _ Shared02.fact121 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact146 : ¬(FirstCountableTopology (sp9)) :=
  propLogic56 _ _ _ Shared02.fact122 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact147 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic57 _ _ _ Shared03.fact121 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact148 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic58 _ _ _ Shared03.fact111 Shared02.fact117 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact149 : T1Space (sp7) :=
  propLogic58 _ _ _ Shared03.fact20 Shared02.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact150 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic57 _ _ _ Shared03.fact21 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact151 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic57 _ _ _ Shared03.fact22 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact152 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic57 _ _ _ Shared03.fact32 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact153 : ¬(T2Space (sp7)) :=
  propLogic57 _ _ _ Shared03.fact36 («conditional_rule.sum-t2» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact154 : CompactSpace (sp7) :=
  propLogic58 _ _ _ Shared03.fact25 Shared02.fact107 («conditional_rule.sum-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact155 : CountablyCompactSpace (sp7) :=
  propLogic58 _ _ _ Shared03.fact29 Shared02.fact118 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact156 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic57 _ _ _ Shared03.fact23 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact157 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic57 _ _ _ Shared03.fact33 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact158 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic58 _ _ _ Shared03.fact24 Shared02.fact113 («conditional_rule.sum-coherent» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact159 : ¬(SequentialSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact109 («conditional_rule.sum-sequential» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact160 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact121 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact161 : ¬(FirstCountableTopology (sp7)) :=
  propLogic56 _ _ _ Shared02.fact122 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact162 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic57 _ _ _ Shared03.fact35 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact163 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic58 _ _ _ Shared03.fact28 Shared02.fact117 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact164 : T1Space (sp8) :=
  propLogic41 _ _ _ Shared00.fact246 Shared02.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact165 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic55 _ _ _ Shared02.fact130 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact166 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic55 _ _ _ Shared02.fact124 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact167 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic55 _ _ _ Shared02.fact126 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact168 : ¬(T2Space (sp8)) :=
  propLogic55 _ _ _ Shared02.fact125 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact169 : CompactSpace (sp8) :=
  propLogic41 _ _ _ Shared00.fact231 Shared02.fact107 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact170 : CountablyCompactSpace (sp8) :=
  propLogic41 _ _ _ Shared00.fact235 Shared02.fact118 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact171 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic55 _ _ _ Shared02.fact112 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact172 : LocallyCompactSpace (sp8) :=
  propLogic41 _ _ _ Shared00.fact240 Shared02.fact127 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact173 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic43 _ _ _ Shared00.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact174 : ¬(SequentialSpace (sp8)) :=
  propLogic55 _ _ _ Shared02.fact109 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact175 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic55 _ _ _ Shared02.fact121 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact176 : ¬(FirstCountableTopology (sp8)) :=
  propLogic55 _ _ _ Shared02.fact122 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact177 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic55 _ _ _ Shared02.fact129 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact178 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic41 _ _ _ Shared00.fact234 Shared02.fact117 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NoetherianMAD.Space)))
private theorem fact179 : T1Space (sp10) :=
  propLogic41 _ _ _ Shared02.fact105 Shared03.fact0 («conditional_rule.sum-t1» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact180 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp10)) :=
  propLogic55 _ _ _ Shared03.fact18 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact181 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic55 _ _ _ Shared03.fact2 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact182 : ¬(TopologyByExample.KCSquare (sp10)) :=
  propLogic55 _ _ _ Shared03.fact15 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact183 : ¬(T2Space (sp10)) :=
  propLogic55 _ _ _ Shared03.fact14 («conditional_rule.sum-t2» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact184 : CompactSpace (sp10) :=
  propLogic41 _ _ _ Shared02.fact107 Shared03.fact6 («conditional_rule.sum-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact185 : CountablyCompactSpace (sp10) :=
  propLogic41 _ _ _ Shared02.fact118 Shared03.fact11 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact186 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic55 _ _ _ Shared03.fact3 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact187 : LocallyCompactSpace (sp10) :=
  propLogic41 _ _ _ Shared02.fact127 Shared03.fact16 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact188 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic41 _ _ _ Shared02.fact113 Shared03.fact5 («conditional_rule.sum-coherent» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact189 : ¬(SequentialSpace (sp10)) :=
  propLogic43 _ _ _ Shared02.fact109 («conditional_rule.sum-sequential» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact190 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic43 _ _ _ Shared02.fact121 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact191 : ¬(FirstCountableTopology (sp10)) :=
  propLogic43 _ _ _ Shared02.fact122 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact192 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic55 _ _ _ Shared03.fact19 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact193 : TopologyByExample.CountablyTightSpace (sp10) :=
  propLogic41 _ _ _ Shared02.fact117 Shared03.fact10 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NoetherianMAD.Space)) (Y := (CofiniteTopology ℕ)))
-- 000000101000001: sum(noetherian-mad, sum(long-ray, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(T1Space ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CountablyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (LocallyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SequentialSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (16704 : Nat).testBit i.val) :=
  Core.mk_realises 16704 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_true fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_true fact14)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16704 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, realises34⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, ?_⟩
    exact Core.mk_realises 16704 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact14))
-- 000001101000001: sum(noetherian-mad, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(T1Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CountablyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SequentialSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (16736 : Nat).testBit i.val) :=
  Core.mk_realises 16736 (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_true fact20) (dec_true fact21) (dec_false fact22) (dec_true fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_true fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16736 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises56⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 16736 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact29))
-- 000001101100001: sum(either-or, noetherian-mad)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space))) := ⟨fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)) = (fun i ↦ (17248 : Nat).testBit i.val) :=
  Core.mk_realises 17248 (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_true fact35) (dec_true fact36) (dec_false fact37) (dec_true fact38) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_true fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17248 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, realises61⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 17248 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact38)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact44))
-- 100000001100001: sum(noetherian-mad, sum(plane, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (T1Space ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SequentialSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (17153 : Nat).testBit i.val) :=
  Core.mk_realises 17153 (dec_true fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_true fact53) (dec_true fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17153 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, realises82⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 17153 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact53)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact59))
-- 100000100010001: sum(multi-fan, sum(long-ray, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (T1Space ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17473 : Nat).testBit i.val) :=
  Core.mk_realises 17473 (dec_true fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_true fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_true fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17473 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises88⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17473 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact69)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact74))
-- 100000100011101: sum(long-ray, multi-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan))) := ⟨fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)) = (fun i ↦ (23617 : Nat).testBit i.val) :=
  Core.mk_realises 23617 (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact85) (dec_true fact86) (dec_true fact87) (dec_false fact88) (dec_true fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23617 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)), inferInstance, realises90⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.MultiFan)), inferInstance, ?_⟩
    exact Core.mk_realises 23617 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact86)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact89))
-- 100000101000001: sum(telophase, sum(long-ray, noetherian-mad))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (T1Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)))) := ⟨fact91, fact93, fact95, fact97, fact99, fact101, fact103, fact105, fact107, fact108, fact110, fact112, fact114, fact116, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))) = (fun i ↦ (16705 : Nat).testBit i.val) :=
  Core.mk_realises 16705 (dec_true fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact101) (dec_true fact103) (dec_false fact105) (dec_true fact107) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_true fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16705 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))), inferInstance, realises97⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NoetherianMAD.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 16705 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact118))
-- 100000101100001: sum(noetherian-mad, sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (T1Space ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (CountablyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SequentialSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (17217 : Nat).testBit i.val) :=
  Core.mk_realises 17217 (dec_true fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_false fact126) (dec_true fact127) (dec_true fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_true fact133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17217 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, realises102⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 17217 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact124)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact126)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact127)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact132)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact133))
-- 100001100000001: sum(multi-fan, noetherian-mad)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) := ⟨fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)) = (fun i ↦ (16481 : Nat).testBit i.val) :=
  Core.mk_realises 16481 (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_true fact139) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16481 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, realises107⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16481 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact138)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact139)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact141)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact147)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact148))
-- 100001100100001: sum(coherent-fan, noetherian-mad)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (T1Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(T2Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (CompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(SequentialSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space))) := ⟨fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)) = (fun i ↦ (16993 : Nat).testBit i.val) :=
  Core.mk_realises 16993 (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_true fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_true fact163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16993 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, realises112⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16993 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact153)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact154)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact155)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact156)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact157)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact159)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact160)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact161)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact162)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact163))
-- 100001101000001: sum(telophase, noetherian-mad)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space))) := ⟨fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)) = (fun i ↦ (16737 : Nat).testBit i.val) :=
  Core.mk_realises 16737 (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact169) (dec_true fact170) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_true fact178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16737 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, realises117⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NoetherianMAD.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16737 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact164)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact165)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact166)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact167)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact168)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact169)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact170)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact171)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact172)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact173)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact174)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact175)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact176)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact177)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact178))
-- 100001101100001: sum(noetherian-mad, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (T1Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CountablyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ))) := ⟨fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (17249 : Nat).testBit i.val) :=
  Core.mk_realises 17249 (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_true fact184) (dec_true fact185) (dec_false fact186) (dec_true fact187) (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_true fact193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17249 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, realises122⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NoetherianMAD.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 17249 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact179)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact180)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact181)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact182)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact183)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact184)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact185)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact186)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact187)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact188)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact189)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact190)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact191)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact192)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact193))
-- 111110110100010: novak-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness210 : (T1Space TopologyByExample.NovakSpace.Carrier) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.NovakSpace.Carrier) ∧ (TopologyByExample.KCSpace TopologyByExample.NovakSpace.Carrier) ∧ (TopologyByExample.KCSquare TopologyByExample.NovakSpace.Carrier) ∧ (T2Space TopologyByExample.NovakSpace.Carrier) ∧ (¬(CompactSpace TopologyByExample.NovakSpace.Carrier)) ∧ (CountablyCompactSpace TopologyByExample.NovakSpace.Carrier) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.NovakSpace.Carrier) ∧ (¬(LocallyCompactSpace TopologyByExample.NovakSpace.Carrier)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NovakSpace.Carrier) ∧ (¬(SequentialSpace TopologyByExample.NovakSpace.Carrier)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier)) ∧ (¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.NovakSpace.Carrier)) := ⟨Shared00.fact74, Shared00.fact75, Shared00.fact69, Shared00.fact70, Shared00.fact65, Shared00.fact59, Shared00.fact63, Shared00.fact53, Shared00.fact72, Shared00.fact57, Shared00.fact67, Shared00.fact68, Shared00.fact66, Shared00.fact73, Shared00.fact62⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises210 : Core.studyRow (TopologyByExample.NovakSpace.Carrier) = (fun i ↦ (8927 : Nat).testBit i.val) :=
  Core.mk_realises 8927 (dec_true Shared00.fact74) (dec_true Shared00.fact75) (dec_true Shared00.fact69) (dec_true Shared00.fact70) (dec_true Shared00.fact65) (dec_false Shared00.fact59) (dec_true Shared00.fact63) (dec_true Shared00.fact53) (dec_false Shared00.fact72) (dec_true Shared00.fact57) (dec_false Shared00.fact67) (dec_false Shared00.fact68) (dec_false Shared00.fact66) (dec_true Shared00.fact73) (dec_false Shared00.fact62)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8927 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, realises210⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.NovakSpace.Carrier)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.NovakSpace.Carrier), inferInstance, ?_⟩
    exact Core.mk_realises 8927 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact74)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.fact75)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared00.fact69)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared00.fact70)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared00.fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact59)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact63)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact72)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared00.fact66)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr Shared00.fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact62))
end TopologyByExample.Slices.WeakSeparation.Witnesses
