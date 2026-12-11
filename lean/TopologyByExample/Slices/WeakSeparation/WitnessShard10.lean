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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OmegaOneTimesSuccessor
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpcRationals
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
Generated witness proof shard 10 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp1 := (OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp2 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp3 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp4 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))
private noncomputable abbrev sp5 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp6 := (OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp7 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp8 := (OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp9 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp10 := (OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(T1Space (sp1)) :=
  propLogic24 _ _ _ Shared00.fact174 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic24 _ _ _ Shared00.fact178 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic26 _ _ _ Shared03.fact101 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic26 _ _ _ Shared03.fact120 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact4 : ¬(T2Space (sp1)) :=
  propLogic26 _ _ _ Shared03.fact134 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact5 : ¬(CompactSpace (sp1)) :=
  propLogic24 _ _ _ Shared00.fact150 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact6 : CountablyCompactSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact109 Shared00.fact157 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic26 _ _ _ Shared03.fact102 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact8 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic26 _ _ _ Shared03.fact124 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact9 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic24 _ _ _ Shared00.fact149 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact10 : ¬(SequentialSpace (sp1)) :=
  propLogic26 _ _ _ Shared03.fact127 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact11 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic26 _ _ _ Shared03.fact119 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact12 : ¬(FirstCountableTopology (sp1)) :=
  propLogic26 _ _ _ Shared03.fact118 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic26 _ _ _ Shared03.fact129 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact14 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact108 Shared00.fact154 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact15 : ¬(T1Space (sp3)) :=
  propLogic26 _ _ _ Shared03.fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact16 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic26 _ _ _ Shared03.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact17 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic26 _ _ _ Shared03.fact147 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact18 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic26 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-square» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact19 : ¬(T2Space (sp3)) :=
  propLogic26 _ _ _ Shared03.fact157 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact20 : ¬(CompactSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact147 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact21 : CountablyCompactSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact143 Shared01.fact149 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact22 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact142 («conditional_rule.sum-anticompact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact23 : LocallyCompactSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact149 Shared01.fact159 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact24 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic26 _ _ _ Shared03.fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact25 : ¬(SequentialSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact151 («conditional_rule.sum-sequential» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact26 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact152 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact27 : ¬(FirstCountableTopology (sp3)) :=
  propLogic24 _ _ _ Shared01.fact150 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact28 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact160 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact29 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact148 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact30 : ¬(T1Space (sp0)) :=
  propLogic26 _ _ _ Shared02.fact63 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact31 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic26 _ _ _ Shared02.fact65 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic26 _ _ _ Shared02.fact47 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact33 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic26 _ _ _ Shared02.fact51 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact34 : ¬(T2Space (sp0)) :=
  propLogic26 _ _ _ Shared02.fact64 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact35 : ¬(CompactSpace (sp0)) :=
  propLogic24 _ _ _ Shared01.fact147 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact36 : CountablyCompactSpace (sp0) :=
  propLogic25 _ _ _ Shared02.fact37 Shared01.fact149 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact37 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic26 _ _ _ Shared02.fact20 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact38 : LocallyCompactSpace (sp0) :=
  propLogic25 _ _ _ Shared02.fact55 Shared01.fact159 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact39 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic25 _ _ _ Shared02.fact21 Shared01.fact145 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact40 : ¬(SequentialSpace (sp0)) :=
  propLogic24 _ _ _ Shared01.fact151 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact41 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic24 _ _ _ Shared01.fact152 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact42 : ¬(FirstCountableTopology (sp0)) :=
  propLogic24 _ _ _ Shared01.fact150 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact43 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic26 _ _ _ Shared02.fact62 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact44 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic24 _ _ _ Shared01.fact148 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact45 : ¬(T1Space (sp9)) :=
  propLogic29 _ _ _ Shared03.fact156 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact46 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp9)) :=
  propLogic29 _ _ _ Shared03.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact47 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic30 _ _ _ Shared03.fact101 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact48 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic30 _ _ _ Shared03.fact120 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact49 : ¬(T2Space (sp9)) :=
  propLogic30 _ _ _ Shared03.fact134 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact50 : CompactSpace (sp9) :=
  propLogic31 _ _ _ Shared03.fact104 Shared03.fact138 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact51 : CountablyCompactSpace (sp9) :=
  propLogic31 _ _ _ Shared03.fact109 Shared03.fact143 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic30 _ _ _ Shared03.fact102 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact53 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic30 _ _ _ Shared03.fact124 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact54 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic29 _ _ _ Shared03.fact136 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact55 : ¬(SequentialSpace (sp9)) :=
  propLogic30 _ _ _ Shared03.fact127 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact56 : ¬(FrechetUrysohnSpace (sp9)) :=
  propLogic30 _ _ _ Shared03.fact119 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : ¬(FirstCountableTopology (sp9)) :=
  propLogic30 _ _ _ Shared03.fact118 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact58 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic30 _ _ _ Shared03.fact129 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact59 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic31 _ _ _ Shared03.fact108 Shared03.fact142 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact60 : ¬(T1Space (sp2)) :=
  propLogic26 _ _ _ Shared02.fact63 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact61 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact65 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact62 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact47 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact63 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic26 _ _ _ Shared02.fact51 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact64 : ¬(T2Space (sp2)) :=
  propLogic26 _ _ _ Shared02.fact64 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact65 : CompactSpace (sp2) :=
  propLogic25 _ _ _ Shared02.fact24 Shared03.fact104 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact66 : CountablyCompactSpace (sp2) :=
  propLogic25 _ _ _ Shared02.fact37 Shared03.fact109 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact67 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact20 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact68 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic24 _ _ _ Shared03.fact124 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact69 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic25 _ _ _ Shared02.fact21 Shared03.fact103 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact70 : ¬(SequentialSpace (sp2)) :=
  propLogic24 _ _ _ Shared03.fact127 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact71 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic24 _ _ _ Shared03.fact119 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact72 : ¬(FirstCountableTopology (sp2)) :=
  propLogic24 _ _ _ Shared03.fact118 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact73 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact62 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact74 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic25 _ _ _ Shared02.fact34 Shared03.fact108 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact75 : T1Space ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic25 _ _ _ Shared02.fact92 Shared03.fact100 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact76 : T1Space (sp4) :=
  propLogic69 _ _ _ Shared02.fact247 fact75 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))
private theorem fact77 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic70 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))
private theorem fact78 : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic24 _ _ _ Shared03.fact101 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact79 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic71 _ _ _ fact78 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))
private theorem fact80 : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic24 _ _ _ Shared03.fact120 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact81 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic71 _ _ _ fact80 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))
private theorem fact82 : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic24 _ _ _ Shared03.fact134 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact83 : ¬(T2Space (sp4)) :=
  propLogic71 _ _ _ fact82 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))
private theorem fact84 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic26 _ _ _ Shared03.fact195 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact85 : ¬(CompactSpace (sp4)) :=
  propLogic71 _ _ _ fact84 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))
private theorem fact86 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic25 _ _ _ Shared03.fact203 Shared03.fact109 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact87 : CountablyCompactSpace (sp4) :=
  propLogic69 _ _ _ Shared02.fact235 fact86 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))
private theorem fact88 : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic26 _ _ _ Shared02.fact97 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact89 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic71 _ _ _ fact88 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))
private theorem fact90 : ¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic24 _ _ _ Shared03.fact124 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact91 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic71 _ _ _ fact90 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))
private theorem fact92 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic70 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))
private theorem fact93 : ¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic24 _ _ _ Shared03.fact127 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact94 : ¬(SequentialSpace (sp4)) :=
  propLogic71 _ _ _ fact93 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))
private theorem fact95 : ¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic24 _ _ _ Shared03.fact119 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact96 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic71 _ _ _ fact95 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))
private theorem fact97 : ¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic24 _ _ _ Shared03.fact118 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact98 : ¬(FirstCountableTopology (sp4)) :=
  propLogic71 _ _ _ fact97 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))
private theorem fact99 : ¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic26 _ _ _ Shared02.fact96 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact100 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic71 _ _ _ fact99 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))
private theorem fact101 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic25 _ _ _ Shared03.fact200 Shared03.fact108 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact102 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic69 _ _ _ Shared02.fact232 fact101 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))
private theorem fact103 : T1Space (sp6) :=
  propLogic25 _ _ _ Shared03.fact100 Shared00.fact145 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact104 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic24 _ _ _ Shared00.fact147 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact105 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact101 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact106 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic26 _ _ _ Shared03.fact120 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact107 : ¬(T2Space (sp6)) :=
  propLogic26 _ _ _ Shared03.fact134 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact108 : ¬(CompactSpace (sp6)) :=
  propLogic24 _ _ _ Shared00.fact112 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact109 : CountablyCompactSpace (sp6) :=
  propLogic25 _ _ _ Shared03.fact109 Shared00.fact125 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact110 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact102 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact111 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact124 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact112 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic25 _ _ _ Shared03.fact103 Shared00.fact110 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact113 : ¬(SequentialSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact127 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact114 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact119 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact115 : ¬(FirstCountableTopology (sp6)) :=
  propLogic26 _ _ _ Shared03.fact118 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact116 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact129 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact117 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic25 _ _ _ Shared03.fact108 Shared00.fact120 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.ArensFort)) (Y := ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact118 : T1Space (sp5) :=
  propLogic25 _ _ _ Shared02.fact247 Shared01.fact135 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact119 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact120 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact121 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic26 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact122 : ¬(T2Space (sp5)) :=
  propLogic26 _ _ _ Shared02.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact123 : ¬(CompactSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact147 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact124 : CountablyCompactSpace (sp5) :=
  propLogic25 _ _ _ Shared02.fact235 Shared01.fact149 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact125 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact142 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact126 : LocallyCompactSpace (sp5) :=
  propLogic25 _ _ _ Shared00.fact191 Shared01.fact159 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact127 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact128 : ¬(SequentialSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact151 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact129 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact152 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact130 : ¬(FirstCountableTopology (sp5)) :=
  propLogic24 _ _ _ Shared01.fact150 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact131 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact160 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact132 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact148 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact133 : T1Space (sp7) :=
  propLogic31 _ _ _ Shared03.fact21 Shared01.fact135 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact134 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic30 _ _ _ Shared03.fact39 («conditional_rule.sum-unique-sequential-limits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact135 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic30 _ _ _ Shared03.fact23 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact136 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic30 _ _ _ Shared03.fact36 («conditional_rule.sum-kc-square» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact137 : ¬(T2Space (sp7)) :=
  propLogic30 _ _ _ Shared03.fact35 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact138 : ¬(CompactSpace (sp7)) :=
  propLogic29 _ _ _ Shared01.fact147 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact139 : CountablyCompactSpace (sp7) :=
  propLogic31 _ _ _ Shared03.fact32 Shared01.fact149 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact140 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic30 _ _ _ Shared03.fact24 («conditional_rule.sum-anticompact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact141 : LocallyCompactSpace (sp7) :=
  propLogic31 _ _ _ Shared03.fact37 Shared01.fact159 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact142 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic31 _ _ _ Shared03.fact26 Shared01.fact145 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact143 : ¬(SequentialSpace (sp7)) :=
  propLogic29 _ _ _ Shared01.fact151 («conditional_rule.sum-sequential» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact144 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic29 _ _ _ Shared01.fact152 («conditional_rule.sum-frechet-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact145 : ¬(FirstCountableTopology (sp7)) :=
  propLogic29 _ _ _ Shared01.fact150 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact146 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic30 _ _ _ Shared03.fact40 («conditional_rule.sum-sequentially-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact147 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic29 _ _ _ Shared01.fact148 («conditional_rule.sum-countable-tightness» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact148 : T1Space (sp10) :=
  propLogic25 _ _ _ Shared03.fact100 Shared03.fact21 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (CofiniteTopology ℕ)))
private theorem fact149 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp10)) :=
  propLogic24 _ _ _ Shared03.fact39 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (CofiniteTopology ℕ)))
private theorem fact150 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic24 _ _ _ Shared03.fact23 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (CofiniteTopology ℕ)))
private theorem fact151 : ¬(TopologyByExample.KCSquare (sp10)) :=
  propLogic24 _ _ _ Shared03.fact36 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (CofiniteTopology ℕ)))
private theorem fact152 : ¬(T2Space (sp10)) :=
  propLogic24 _ _ _ Shared03.fact35 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (CofiniteTopology ℕ)))
private theorem fact153 : CompactSpace (sp10) :=
  propLogic25 _ _ _ Shared03.fact104 Shared03.fact27 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (CofiniteTopology ℕ)))
private theorem fact154 : CountablyCompactSpace (sp10) :=
  propLogic25 _ _ _ Shared03.fact109 Shared03.fact32 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (CofiniteTopology ℕ)))
private theorem fact155 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic24 _ _ _ Shared03.fact24 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (CofiniteTopology ℕ)))
private theorem fact156 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic26 _ _ _ Shared03.fact124 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (CofiniteTopology ℕ)))
private theorem fact157 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic25 _ _ _ Shared03.fact103 Shared03.fact26 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (CofiniteTopology ℕ)))
private theorem fact158 : ¬(SequentialSpace (sp10)) :=
  propLogic26 _ _ _ Shared03.fact127 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (CofiniteTopology ℕ)))
private theorem fact159 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic26 _ _ _ Shared03.fact119 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (CofiniteTopology ℕ)))
private theorem fact160 : ¬(FirstCountableTopology (sp10)) :=
  propLogic26 _ _ _ Shared03.fact118 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (CofiniteTopology ℕ)))
private theorem fact161 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic24 _ _ _ Shared03.fact40 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (CofiniteTopology ℕ)))
private theorem fact162 : TopologyByExample.CountablyTightSpace (sp10) :=
  propLogic25 _ _ _ Shared03.fact108 Shared03.fact31 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (CofiniteTopology ℕ)))
private theorem fact163 : T1Space (sp8) :=
  propLogic31 _ _ _ Shared02.fact178 Shared01.fact135 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact164 : TopologyByExample.UniqueSequentialLimitsSpace (sp8) :=
  propLogic31 _ _ _ Shared02.fact179 Shared01.fact161 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint ℚ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact165 : TopologyByExample.KCSpace (sp8) :=
  propLogic31 _ _ _ Shared02.fact171 Shared01.fact144 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact166 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic30 _ _ _ Shared02.fact174 («conditional_rule.sum-kc-square» (X := (OnePoint ℚ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact167 : ¬(T2Space (sp8)) :=
  propLogic30 _ _ _ Shared02.fact173 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact168 : ¬(CompactSpace (sp8)) :=
  propLogic29 _ _ _ Shared01.fact147 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact169 : CountablyCompactSpace (sp8) :=
  propLogic31 _ _ _ Shared02.fact169 Shared01.fact149 («conditional_rule.sum-countably-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact170 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic29 _ _ _ Shared01.fact142 («conditional_rule.sum-anticompact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact171 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic30 _ _ _ Shared02.fact176 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact172 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic31 _ _ _ Shared02.fact167 Shared01.fact145 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact173 : ¬(SequentialSpace (sp8)) :=
  propLogic29 _ _ _ Shared01.fact151 («conditional_rule.sum-sequential» (X := (OnePoint ℚ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact174 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic29 _ _ _ Shared01.fact152 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint ℚ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact175 : ¬(FirstCountableTopology (sp8)) :=
  propLogic29 _ _ _ Shared01.fact150 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact176 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic29 _ _ _ Shared01.fact160 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint ℚ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
private theorem fact177 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic29 _ _ _ Shared01.fact148 («conditional_rule.sum-countable-tightness» (X := (OnePoint ℚ)) (Y := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
-- 000000100000001: sum(opc-arens-fort, sum(long-ray, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (16448 : Nat).testBit i.val) :=
  Core.mk_realises 16448 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_true fact14)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16448 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, realises22⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, ?_⟩
    exact Core.mk_realises 16448 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact14))
-- 000000101000000: sum(poset-two-zeros, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (320 : Nat).testBit i.val) :=
  Core.mk_realises 320 (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_true fact21) (dec_false fact22) (dec_true fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (320 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises31⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 320 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact29))
-- 000000101100000: sum(either-or, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (832 : Nat).testBit i.val) :=
  Core.mk_realises 832 (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact36) (dec_false fact37) (dec_true fact38) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (832 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises35⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 832 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact38)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact44))
-- 000001100000001: sum(opc-arens-fort, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (16480 : Nat).testBit i.val) :=
  Core.mk_realises 16480 (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_true fact50) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16480 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises40⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 16480 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact49)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact50)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact59))
-- 000001100100001: sum(either-or, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (16992 : Nat).testBit i.val) :=
  Core.mk_realises 16992 (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_true fact65) (dec_true fact66) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_true fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16992 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, realises45⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, ?_⟩
    exact Core.mk_realises 16992 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact64)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact74))
-- 100000100000001: sum(telophase, sum(long-ray, opc-arens-fort))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (T1Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact76, fact77, fact79, fact81, fact83, fact85, fact87, fact89, fact91, fact92, fact94, fact96, fact98, fact100, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) = (fun i ↦ (16449 : Nat).testBit i.val) :=
  Core.mk_realises 16449 (dec_true fact76) (dec_false fact77) (dec_false fact79) (dec_false fact81) (dec_false fact83) (dec_false fact85) (dec_true fact87) (dec_false fact89) (dec_false fact91) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_true fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16449 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))), inferInstance, realises77⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.LongRay) ⊕ (OnePoint TopologyByExample.ArensFort))), inferInstance, ?_⟩
    exact Core.mk_realises 16449 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact102))
-- 100000100100001: sum(opc-arens-fort, sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (16961 : Nat).testBit i.val) :=
  Core.mk_realises 16961 (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_true fact109) (dec_false fact110) (dec_false fact111) (dec_true fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_true fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16961 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, realises82⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.ArensFort) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 16961 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact117))
-- 100000101000000: sum(telophase, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (321 : Nat).testBit i.val) :=
  Core.mk_realises 321 (dec_true fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_true fact124) (dec_false fact125) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (321 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises86⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 321 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact125)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact132))
-- 100000101100000: sum(cofinite-naturals, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (833 : Nat).testBit i.val) :=
  Core.mk_realises 833 (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_true fact139) (dec_false fact140) (dec_true fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (833 : Nat).testBit i.val) := by
  first
  | exact ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises90⟩
  | let smallEquiv := (equivShrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 833 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact140)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact141)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact147))
-- 100001100100001: sum(opc-arens-fort, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ))) := ⟨fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (16993 : Nat).testBit i.val) :=
  Core.mk_realises 16993 (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_true fact153) (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_true fact162)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16993 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ)), inferInstance, realises99⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.ArensFort) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 16993 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact148)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact152)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact153)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact154)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact155)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact156)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact159)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact160)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact161)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact162))
-- 111000100100000: sum(opc-rationals, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (583 : Nat).testBit i.val) :=
  Core.mk_realises 583 (dec_true fact163) (dec_true fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (583 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises125⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint ℚ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 583 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact163)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact164)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact165)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact166)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact167)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact168)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact169)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact170)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact171)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact172)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact173)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact174)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact175)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact176)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact177))
end TopologyByExample.Slices.WeakSeparation.Witnesses
