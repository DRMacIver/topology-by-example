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
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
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
private noncomputable abbrev sp0 := (TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev sp1 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)
private noncomputable abbrev sp2 := (TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp3 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp4 := (TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp5 := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp6 := (TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp7 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp8 := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp9 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp10 := (TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(T1Space (sp1)) :=
  propLogic28 _ _ _ Shared03.fact194 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact120 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact102 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic28 _ _ _ Shared01.fact106 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact4 : ¬(T2Space (sp1)) :=
  propLogic28 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact5 : ¬(CompactSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact77 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact6 : CountablyCompactSpace (sp1) :=
  propLogic29 _ _ _ Shared03.fact179 Shared02.fact79 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact76 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact8 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact88 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact9 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact77 Shared02.fact75 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact10 : ¬(SequentialSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact81 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact11 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact82 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact12 : ¬(FirstCountableTopology (sp1)) :=
  propLogic27 _ _ _ Shared02.fact83 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact117 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact14 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic27 _ _ _ Shared02.fact78 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact15 : ¬(T1Space (sp2)) :=
  propLogic27 _ _ _ Shared00.fact215 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact16 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic27 _ _ _ Shared00.fact219 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact17 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic27 _ _ _ Shared00.fact204 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact18 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic27 _ _ _ Shared00.fact206 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact19 : ¬(T2Space (sp2)) :=
  propLogic27 _ _ _ Shared00.fact217 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact20 : ¬(CompactSpace (sp2)) :=
  propLogic27 _ _ _ Shared00.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact21 : CountablyCompactSpace (sp2) :=
  propLogic29 _ _ _ Shared01.fact135 Shared00.fact198 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact22 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic28 _ _ _ Shared01.fact127 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact23 : LocallyCompactSpace (sp2) :=
  propLogic29 _ _ _ Shared01.fact142 Shared00.fact208 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact24 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic27 _ _ _ Shared00.fact190 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact25 : SequentialSpace (sp2) :=
  propLogic29 _ _ _ Shared01.fact133 Shared00.fact210 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact26 : FrechetUrysohnSpace (sp2) :=
  propLogic29 _ _ _ Shared01.fact132 Shared00.fact202 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact27 : ¬(FirstCountableTopology (sp2)) :=
  propLogic28 _ _ _ Shared01.fact138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact28 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic28 _ _ _ Shared01.fact143 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact29 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic29 _ _ _ Shared01.fact134 Shared00.fact195 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact30 : ¬(T1Space (sp0)) :=
  propLogic27 _ _ _ Shared03.fact195 («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact31 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact71 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact33 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic28 _ _ _ Shared02.fact68 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact34 : ¬(T2Space (sp0)) :=
  propLogic28 _ _ _ Shared02.fact70 («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact35 : CompactSpace (sp0) :=
  propLogic29 _ _ _ Shared02.fact61 Shared03.fact163 («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact36 : CountablyCompactSpace (sp0) :=
  propLogic29 _ _ _ Shared02.fact66 Shared03.fact181 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact37 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact60 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact38 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact69 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact59 («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact40 : SequentialSpace (sp0) :=
  propLogic29 _ _ _ Shared02.fact64 Shared03.fact190 («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact41 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic27 _ _ _ Shared03.fact185 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact42 : ¬(FirstCountableTopology (sp0)) :=
  propLogic27 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact43 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact72 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact44 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic29 _ _ _ Shared02.fact65 Shared03.fact176 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact45 : ¬(T1Space (sp5)) :=
  propLogic31 _ _ _ Shared01.fact206 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact46 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic31 _ _ _ Shared01.fact208 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact47 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic31 _ _ _ Shared01.fact197 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact48 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic31 _ _ _ Shared01.fact198 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact49 : ¬(T2Space (sp5)) :=
  propLogic31 _ _ _ Shared01.fact207 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact50 : CompactSpace (sp5) :=
  propLogic33 _ _ _ Shared01.fact123 Shared01.fact188 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact51 : CountablyCompactSpace (sp5) :=
  propLogic33 _ _ _ Shared01.fact135 Shared01.fact193 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic32 _ _ _ Shared01.fact127 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact53 : LocallyCompactSpace (sp5) :=
  propLogic33 _ _ _ Shared01.fact142 Shared01.fact199 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact54 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic31 _ _ _ Shared01.fact186 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact55 : SequentialSpace (sp5) :=
  propLogic33 _ _ _ Shared01.fact133 Shared01.fact203 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact56 : FrechetUrysohnSpace (sp5) :=
  propLogic33 _ _ _ Shared01.fact132 Shared01.fact196 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : ¬(FirstCountableTopology (sp5)) :=
  propLogic32 _ _ _ Shared01.fact138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact58 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic32 _ _ _ Shared01.fact143 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact59 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic33 _ _ _ Shared01.fact134 Shared01.fact192 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact60 : ¬(T1Space (sp3)) :=
  propLogic28 _ _ _ Shared03.fact194 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact61 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic28 _ _ _ Shared01.fact120 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact62 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic28 _ _ _ Shared01.fact102 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact63 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic28 _ _ _ Shared01.fact106 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact64 : ¬(T2Space (sp3)) :=
  propLogic28 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact65 : CompactSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact161 Shared01.fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact66 : CountablyCompactSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact179 Shared01.fact135 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact67 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic28 _ _ _ Shared01.fact76 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact68 : LocallyCompactSpace (sp3) :=
  propLogic29 _ _ _ Shared01.fact110 Shared01.fact142 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact69 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic29 _ _ _ Shared01.fact77 Shared01.fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact70 : SequentialSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact189 Shared01.fact133 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact71 : FrechetUrysohnSpace (sp3) :=
  propLogic29 _ _ _ Shared01.fact96 Shared01.fact132 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact72 : ¬(FirstCountableTopology (sp3)) :=
  propLogic27 _ _ _ Shared01.fact138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact73 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic28 _ _ _ Shared01.fact117 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact74 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact173 Shared01.fact134 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact75 : T1Space (sp4) :=
  propLogic29 _ _ _ Shared01.fact137 Shared01.fact243 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact76 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic27 _ _ _ Shared01.fact245 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact77 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic27 _ _ _ Shared01.fact235 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact78 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic27 _ _ _ Shared01.fact236 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact79 : ¬(T2Space (sp4)) :=
  propLogic27 _ _ _ Shared01.fact244 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact80 : ¬(CompactSpace (sp4)) :=
  propLogic27 _ _ _ Shared01.fact225 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact81 : CountablyCompactSpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact135 Shared01.fact233 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact82 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic28 _ _ _ Shared01.fact127 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact83 : LocallyCompactSpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact142 Shared01.fact240 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact84 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact131 Shared01.fact223 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact85 : SequentialSpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact133 Shared01.fact241 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact86 : FrechetUrysohnSpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact132 Shared01.fact234 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact87 : ¬(FirstCountableTopology (sp4)) :=
  propLogic28 _ _ _ Shared01.fact138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact88 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic28 _ _ _ Shared01.fact143 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact89 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact134 Shared01.fact230 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact90 : T1Space (sp8) :=
  propLogic29 _ _ _ Shared02.fact73 Shared01.fact137 («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact91 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic28 _ _ _ Shared02.fact71 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact92 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic28 _ _ _ Shared02.fact67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact93 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic28 _ _ _ Shared02.fact68 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact94 : ¬(T2Space (sp8)) :=
  propLogic28 _ _ _ Shared02.fact70 («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact95 : CompactSpace (sp8) :=
  propLogic29 _ _ _ Shared02.fact61 Shared01.fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact96 : CountablyCompactSpace (sp8) :=
  propLogic29 _ _ _ Shared02.fact66 Shared01.fact135 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact97 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic27 _ _ _ Shared01.fact127 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact98 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic28 _ _ _ Shared02.fact69 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact99 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic28 _ _ _ Shared02.fact59 («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact100 : SequentialSpace (sp8) :=
  propLogic29 _ _ _ Shared02.fact64 Shared01.fact133 («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact101 : FrechetUrysohnSpace (sp8) :=
  propLogic29 _ _ _ Shared02.fact63 Shared01.fact132 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact102 : ¬(FirstCountableTopology (sp8)) :=
  propLogic27 _ _ _ Shared01.fact138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact103 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic27 _ _ _ Shared01.fact143 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact104 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic29 _ _ _ Shared02.fact65 Shared01.fact134 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact105 : T1Space (sp6) :=
  propLogic33 _ _ _ Shared00.fact16 Shared01.fact137 («conditional_rule.sum-t1» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact106 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic32 _ _ _ Shared00.fact17 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact107 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic32 _ _ _ Shared00.fact18 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact108 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic32 _ _ _ Shared00.fact27 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact109 : ¬(T2Space (sp6)) :=
  propLogic32 _ _ _ Shared00.fact30 («conditional_rule.sum-t2» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact110 : CompactSpace (sp6) :=
  propLogic33 _ _ _ Shared00.fact21 Shared01.fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact111 : CountablyCompactSpace (sp6) :=
  propLogic33 _ _ _ Shared00.fact26 Shared01.fact135 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact112 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic32 _ _ _ Shared00.fact19 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact113 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic32 _ _ _ Shared00.fact28 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact114 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic33 _ _ _ Shared00.fact20 Shared01.fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact115 : SequentialSpace (sp6) :=
  propLogic33 _ _ _ Shared00.fact24 Shared01.fact133 («conditional_rule.sum-sequential» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact116 : FrechetUrysohnSpace (sp6) :=
  propLogic33 _ _ _ Shared00.fact23 Shared01.fact132 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact117 : ¬(FirstCountableTopology (sp6)) :=
  propLogic31 _ _ _ Shared01.fact138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact118 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic32 _ _ _ Shared00.fact29 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact119 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic33 _ _ _ Shared00.fact25 Shared01.fact134 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact120 : T1Space (sp7) :=
  propLogic29 _ _ _ Shared02.fact204 Shared01.fact137 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact121 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic28 _ _ _ Shared02.fact206 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact122 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic28 _ _ _ Shared02.fact196 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact123 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic28 _ _ _ Shared02.fact197 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact124 : ¬(T2Space (sp7)) :=
  propLogic28 _ _ _ Shared02.fact205 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact125 : CompactSpace (sp7) :=
  propLogic29 _ _ _ Shared02.fact189 Shared01.fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact126 : CountablyCompactSpace (sp7) :=
  propLogic29 _ _ _ Shared02.fact193 Shared01.fact135 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact127 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic27 _ _ _ Shared01.fact127 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact128 : LocallyCompactSpace (sp7) :=
  propLogic29 _ _ _ Shared02.fact198 Shared01.fact142 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact129 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic28 _ _ _ Shared02.fact186 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact130 : SequentialSpace (sp7) :=
  propLogic29 _ _ _ Shared02.fact200 Shared01.fact133 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact131 : FrechetUrysohnSpace (sp7) :=
  propLogic29 _ _ _ Shared02.fact195 Shared01.fact132 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact132 : ¬(FirstCountableTopology (sp7)) :=
  propLogic27 _ _ _ Shared01.fact138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact133 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic27 _ _ _ Shared01.fact143 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact134 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic29 _ _ _ Shared02.fact192 Shared01.fact134 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact135 : T1Space (sp10) :=
  propLogic29 _ _ _ Shared01.fact137 Shared01.fact19 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact136 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp10)) :=
  propLogic27 _ _ _ Shared01.fact37 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact137 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic27 _ _ _ Shared01.fact21 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact138 : ¬(TopologyByExample.KCSquare (sp10)) :=
  propLogic27 _ _ _ Shared01.fact34 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact139 : ¬(T2Space (sp10)) :=
  propLogic27 _ _ _ Shared01.fact33 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact140 : CompactSpace (sp10) :=
  propLogic29 _ _ _ Shared01.fact123 Shared01.fact25 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact141 : CountablyCompactSpace (sp10) :=
  propLogic29 _ _ _ Shared01.fact135 Shared01.fact30 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact142 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic27 _ _ _ Shared01.fact22 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact143 : LocallyCompactSpace (sp10) :=
  propLogic29 _ _ _ Shared01.fact142 Shared01.fact35 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact144 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic29 _ _ _ Shared01.fact131 Shared01.fact24 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact145 : SequentialSpace (sp10) :=
  propLogic29 _ _ _ Shared01.fact133 Shared01.fact36 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact146 : FrechetUrysohnSpace (sp10) :=
  propLogic29 _ _ _ Shared01.fact132 Shared01.fact32 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact147 : ¬(FirstCountableTopology (sp10)) :=
  propLogic28 _ _ _ Shared01.fact138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact148 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic27 _ _ _ Shared01.fact38 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact149 : TopologyByExample.CountablyTightSpace (sp10) :=
  propLogic29 _ _ _ Shared01.fact134 Shared01.fact29 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact150 : TopologyByExample.UniqueSequentialLimitsSpace (sp9) :=
  propLogic29 _ _ _ Shared00.fact88 Shared01.fact144 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact151 : TopologyByExample.KCSpace (sp9) :=
  propLogic29 _ _ _ Shared02.fact163 Shared01.fact130 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact152 : TopologyByExample.KCSquare (sp9) :=
  propLogic29 _ _ _ Shared00.fact82 Shared01.fact139 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact153 : T2Space (sp9) :=
  propLogic29 _ _ _ Shared02.fact162 Shared01.fact128 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact154 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic29 _ _ _ Shared02.fact164 Shared01.fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact155 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
private theorem fact156 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
private theorem fact157 : T2Space Bool :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
private theorem fact158 : T1Space Bool :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
private theorem fact159 : TopologyByExample.KCSpace Bool :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Bool)))
private theorem fact160 : TopologyByExample.UniqueSequentialLimitsSpace Bool :=
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Bool)))
private theorem fact161 : TopologyByExample.KCSquare Bool :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (Bool)))
private theorem fact162 : TopologyByExample.AnticompactSpace Bool :=
  propLogic1 _ _ Shared03.fact159 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (Bool)))
private theorem fact163 : TopologyByExample.CoherentSpace Bool :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (Bool)))
private theorem fact164 : ExtremallyDisconnected Bool :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Bool)))
private theorem fact165 : TopologyByExample.SequentiallyDiscreteSpace Bool :=
  propLogic26 _ _ _ fact164 fact157 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Bool)))
-- 000000100100000: sum(either-or, novak-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)) = (fun i ↦ (576 : Nat).testBit i.val) :=
  Core.mk_realises 576 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact8) (dec_true fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (576 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, realises28⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, ?_⟩
    exact Core.mk_realises 576 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact14))
-- 000000101011001: sum(fort-two-to-c, sum(long-ray, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (19776 : Nat).testBit i.val) :=
  Core.mk_realises 19776 (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_true fact21) (dec_false fact22) (dec_true fact23) (dec_false fact24) (dec_true fact25) (dec_true fact26) (dec_false fact27) (dec_false fact28) (dec_true fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19776 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, realises36⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, ?_⟩
    exact Core.mk_realises 19776 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact25)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact29))
-- 000001100010001: sum(multi-fan, sum(either-or, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(T1Space ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17504 : Nat).testBit i.val) :=
  Core.mk_realises 17504 (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_true fact35) (dec_true fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_true fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_true fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17504 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises47⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17504 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact44))
-- 000001101011001: sum(fort-two-to-c, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (19808 : Nat).testBit i.val) :=
  Core.mk_realises 19808 (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_true fact50) (dec_true fact51) (dec_false fact52) (dec_true fact53) (dec_false fact54) (dec_true fact55) (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19808 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises58⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 19808 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact49)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact50)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact55)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact59))
-- 000001101111001: sum(either-or, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) := ⟨fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (20320 : Nat).testBit i.val) :=
  Core.mk_realises 20320 (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_true fact65) (dec_true fact66) (dec_false fact67) (dec_true fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_false fact72) (dec_false fact73) (dec_true fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20320 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, realises63⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 20320 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact64)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact68)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact69)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact70)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact74))
-- 100000101111001: sum(fort-two-to-c, sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (20289 : Nat).testBit i.val) :=
  Core.mk_realises 20289 (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_true fact81) (dec_false fact82) (dec_true fact83) (dec_true fact84) (dec_true fact85) (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_true fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20289 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, realises104⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 20289 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact82)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact84)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact89))
-- 100001100011001: sum(multi-fan, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space))) := ⟨fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (19553 : Nat).testBit i.val) :=
  Core.mk_realises 19553 (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_true fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_true fact100) (dec_true fact101) (dec_false fact102) (dec_false fact103) (dec_true fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19553 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, realises109⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 19553 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact94)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact95)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact100)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact104))
-- 100001100111001: sum(coherent-fan, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (T1Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T2Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))) := ⟨fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (20065 : Nat).testBit i.val) :=
  Core.mk_realises 20065 (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_true fact111) (dec_false fact112) (dec_false fact113) (dec_true fact114) (dec_true fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_true fact119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20065 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, realises114⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 20065 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact109)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact110)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact114)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact115)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact118)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact119))
-- 100001101011001: sum(telophase, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))) := ⟨fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (19809 : Nat).testBit i.val) :=
  Core.mk_realises 19809 (dec_true fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_true fact126) (dec_false fact127) (dec_true fact128) (dec_false fact129) (dec_true fact130) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19809 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, realises119⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 19809 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact124)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact125)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact127)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact129)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact130)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact133)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact134))
-- 100001101111001: sum(fort-two-to-c, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))) := ⟨fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (20321 : Nat).testBit i.val) :=
  Core.mk_realises 20321 (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_true fact141) (dec_false fact142) (dec_true fact143) (dec_true fact144) (dec_true fact145) (dec_true fact146) (dec_false fact147) (dec_false fact148) (dec_true fact149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20321 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, realises124⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 20321 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact139)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact140)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact141)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact142)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact143)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact144)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact145)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact147)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact148)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact149))
-- 111110101111001: sum(long-ray, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) := ⟨Shared00.fact188, fact150, fact151, fact152, fact153, Shared00.fact167, Shared00.fact173, Shared00.fact166, Shared00.fact183, fact154, Shared00.fact184, Shared00.fact179, Shared00.fact178, Shared00.fact187, Shared00.fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (20319 : Nat).testBit i.val) :=
  Core.mk_realises 20319 (dec_true Shared00.fact188) (dec_true fact150) (dec_true fact151) (dec_true fact152) (dec_true fact153) (dec_false Shared00.fact167) (dec_true Shared00.fact173) (dec_false Shared00.fact166) (dec_true Shared00.fact183) (dec_true fact154) (dec_true Shared00.fact184) (dec_true Shared00.fact179) (dec_false Shared00.fact178) (dec_false Shared00.fact187) (dec_true Shared00.fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20319 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, realises208⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 20319 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact188)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact150)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact151)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact152)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact153)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact167)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact173)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact166)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact183)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact154)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared00.fact184)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared00.fact179)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared00.fact178)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact187)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.fact171))
-- 111111101111001: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (T1Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSquare TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.FortTwoToC.Space)) ∧ (LocallyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space) ∧ (SequentialSpace TopologyByExample.FortTwoToC.Space) ∧ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) := ⟨Shared01.fact137, Shared01.fact144, Shared01.fact130, Shared01.fact139, Shared01.fact128, Shared01.fact123, Shared01.fact135, Shared01.fact127, Shared01.fact142, Shared01.fact131, Shared01.fact133, Shared01.fact132, Shared01.fact138, Shared01.fact143, Shared01.fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (20351 : Nat).testBit i.val) :=
  Core.mk_realises 20351 (dec_true Shared01.fact137) (dec_true Shared01.fact144) (dec_true Shared01.fact130) (dec_true Shared01.fact139) (dec_true Shared01.fact128) (dec_true Shared01.fact123) (dec_true Shared01.fact135) (dec_false Shared01.fact127) (dec_true Shared01.fact142) (dec_true Shared01.fact131) (dec_true Shared01.fact133) (dec_true Shared01.fact132) (dec_false Shared01.fact138) (dec_false Shared01.fact143) (dec_true Shared01.fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20351 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, realises215⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.FortTwoToC.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.FortTwoToC.Space), inferInstance, ?_⟩
    exact Core.mk_realises 20351 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact137)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.fact144)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.fact130)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared01.fact139)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared01.fact128)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact123)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact127)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact142)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact131)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.fact133)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact143)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.fact134))
-- 111111111111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (T1Space Bool) ∧ (TopologyByExample.UniqueSequentialLimitsSpace Bool) ∧ (TopologyByExample.KCSpace Bool) ∧ (TopologyByExample.KCSquare Bool) ∧ (T2Space Bool) ∧ (CompactSpace Bool) ∧ (CountablyCompactSpace Bool) ∧ (TopologyByExample.AnticompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (TopologyByExample.CoherentSpace Bool) ∧ (SequentialSpace Bool) ∧ (FrechetUrysohnSpace Bool) ∧ (FirstCountableTopology Bool) ∧ (TopologyByExample.SequentiallyDiscreteSpace Bool) ∧ (TopologyByExample.CountablyTightSpace Bool) := ⟨fact158, fact160, fact159, fact161, fact157, Shared03.fact160, Shared03.fact178, fact162, Shared02.fact33, fact163, Shared03.fact188, Shared03.fact187, Shared03.fact186, fact165, Shared03.fact172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow (Bool) = (fun i ↦ (32767 : Nat).testBit i.val) :=
  Core.mk_realises 32767 (dec_true fact158) (dec_true fact160) (dec_true fact159) (dec_true fact161) (dec_true fact157) (dec_true Shared03.fact160) (dec_true Shared03.fact178) (dec_true fact162) (dec_true Shared02.fact33) (dec_true fact163) (dec_true Shared03.fact188) (dec_true Shared03.fact187) (dec_true Shared03.fact186) (dec_true fact165) (dec_true Shared03.fact172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (32767 : Nat).testBit i.val) := by
  first
  | exact ⟨(Bool), inferInstance, realises217⟩
  | let smallEquiv := (equivShrink.{0} (Bool)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Bool), inferInstance, ?_⟩
    exact Core.mk_realises 32767 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact158)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact160)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact159)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact161)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact157)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact160)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact178)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact162)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact33)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact163)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact188)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared03.fact187)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared03.fact186)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact165)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact172))
end TopologyByExample.Slices.WeakSeparation.Witnesses
