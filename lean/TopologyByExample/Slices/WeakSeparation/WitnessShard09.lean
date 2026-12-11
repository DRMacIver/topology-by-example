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
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleUltrafilter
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
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))
private noncomputable abbrev sp1 := (TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev sp2 := (TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))
private noncomputable abbrev sp3 := (OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))
private noncomputable abbrev sp4 := (ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev sp5 := (ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp6 := (ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp7 := (ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp8 := (TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty (ℕ → TopologyByExample.OmegaOne) := by
  have h3 : Nonempty (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h3
private theorem fact1 : ¬(T1Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h4 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition0
  propLogic65 _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact2 : ¬(T1Space (sp0)) :=
  propLogic24 _ _ _ fact1 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact3 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact4 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic24 _ _ _ fact3 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact5 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic26 _ _ _ Shared01.fact36 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact6 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic26 _ _ _ Shared01.fact37 («conditional_rule.sum-kc-square» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact7 : ¬(T2Space (sp0)) :=
  propLogic26 _ _ _ Shared01.fact40 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact8 : ¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic64 _ _ Shared00.fact59 («conditional_rule.closed-extension-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact9 : ¬(CompactSpace (sp0)) :=
  propLogic24 _ _ _ fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact10 : CountablyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic45 _ _ Shared00.fact65 («conditional_rule.closed-extension-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact11 : CountablyCompactSpace (sp0) :=
  propLogic25 _ _ _ Shared01.fact31 fact10 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact12 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic26 _ _ _ Shared01.fact26 («conditional_rule.sum-anticompact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact13 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic64 _ _ Shared00.fact68 («conditional_rule.closed-extension-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact14 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic24 _ _ _ fact13 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic26 _ _ _ Shared01.fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact16 : ¬(SequentialSpace (sp0)) :=
  propLogic26 _ _ _ Shared01.fact34 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact17 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic26 _ _ _ Shared01.fact35 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact18 : ¬(FirstCountableTopology (sp0)) :=
  propLogic26 _ _ _ Shared01.fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact19 : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic73 _ _ Shared00.fact53 («conditional_rule.closed-extension-has-nontrivial-convergent-sequence» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact20 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic15 _ _ fact19 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact21 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic24 _ _ _ fact20 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact22 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic26 _ _ _ Shared01.fact30 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact23 : ¬(T1Space (sp1)) :=
  propLogic26 _ _ _ Shared03.fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp6)))
private theorem fact24 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic26 _ _ _ Shared03.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp6)))
private theorem fact25 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic26 _ _ _ Shared03.fact147 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp6)))
private theorem fact26 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic26 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-square» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp6)))
private theorem fact27 : ¬(T2Space (sp1)) :=
  propLogic26 _ _ _ Shared03.fact157 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp6)))
private theorem fact28 : ¬(CompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared00.fact59 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact29 : ¬(CompactSpace (sp1)) :=
  propLogic24 _ _ _ fact28 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp6)))
private theorem fact30 : CountablyCompactSpace (sp6) :=
  propLogic25 _ _ _ Shared00.fact65 Shared03.fact181 («conditional_rule.sum-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact31 : CountablyCompactSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact143 fact30 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp6)))
private theorem fact32 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic26 _ _ _ Shared03.fact137 («conditional_rule.sum-anticompact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp6)))
private theorem fact33 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared00.fact68 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact34 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic24 _ _ _ fact33 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp6)))
private theorem fact35 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic26 _ _ _ Shared03.fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp6)))
private theorem fact36 : SequentialSpace (sp6) :=
  propLogic25 _ _ _ Shared00.fact62 Shared03.fact178 («conditional_rule.sum-sequential» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact37 : SequentialSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact153 fact36 («conditional_rule.sum-sequential» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp6)))
private theorem fact38 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic24 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact39 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic24 _ _ _ fact38 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp6)))
private theorem fact40 : ¬(FirstCountableTopology (sp6)) :=
  propLogic24 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact41 : ¬(FirstCountableTopology (sp1)) :=
  propLogic24 _ _ _ fact40 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp6)))
private theorem fact42 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic26 _ _ _ Shared03.fact155 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp6)))
private theorem fact43 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic25 _ _ _ Shared00.fact63 Shared03.fact179 («conditional_rule.sum-countable-tightness» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact44 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact142 fact43 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp6)))
private theorem fact45 : ¬(T1Space (sp7)) :=
  propLogic24 _ _ _ Shared03.fact156 («conditional_rule.sum-t1» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact46 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact158 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact47 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact147 («conditional_rule.sum-kc-space» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact48 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic24 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-square» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact49 : ¬(T2Space (sp7)) :=
  propLogic24 _ _ _ Shared03.fact157 («conditional_rule.sum-t2» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact50 : ¬(CompactSpace (sp7)) :=
  propLogic26 _ _ _ Shared00.fact59 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact51 : CountablyCompactSpace (sp7) :=
  propLogic25 _ _ _ Shared00.fact65 Shared03.fact143 («conditional_rule.sum-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact52 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic26 _ _ _ Shared00.fact55 («conditional_rule.sum-anticompact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact53 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic26 _ _ _ Shared00.fact68 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact54 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact136 («conditional_rule.sum-coherent» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact55 : SequentialSpace (sp7) :=
  propLogic25 _ _ _ Shared00.fact62 Shared03.fact153 («conditional_rule.sum-sequential» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact56 : FrechetUrysohnSpace (sp7) :=
  propLogic25 _ _ _ Shared00.fact61 Shared03.fact146 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact57 : FirstCountableTopology (sp7) :=
  propLogic25 _ _ _ Shared00.fact60 Shared03.fact145 («conditional_rule.sum-first-countable» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact58 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic26 _ _ _ Shared00.fact54 («conditional_rule.sum-sequentially-discrete» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact59 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic25 _ _ _ Shared00.fact63 Shared03.fact142 («conditional_rule.sum-countable-tightness» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact60 : ¬(T1Space (sp3)) :=
  propLogic29 _ _ _ fact1 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact61 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic29 _ _ _ fact3 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact62 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h127 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition0
  propLogic65 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact63 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic29 _ _ _ fact62 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact64 : ¬(TopologyByExample.KCSquare (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact65 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic29 _ _ _ fact64 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact66 : ¬(T2Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h136 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition0
  propLogic65 _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact67 : ¬(T2Space (sp3)) :=
  propLogic29 _ _ _ fact66 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact68 : ¬(CompactSpace (sp3)) :=
  propLogic29 _ _ _ fact8 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact69 : CountablyCompactSpace (sp3) :=
  propLogic31 _ _ _ Shared03.fact73 fact10 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact70 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact68 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact71 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic29 _ _ _ fact13 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact72 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic45 _ _ Shared00.fact58 («conditional_rule.closed-extension-coherent» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact73 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic31 _ _ _ Shared03.fact71 fact72 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact74 : ¬(SequentialSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact79 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact75 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact80 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact76 : ¬(FirstCountableTopology (sp3)) :=
  propLogic30 _ _ _ Shared03.fact78 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact77 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact95 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact78 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic30 _ _ _ Shared03.fact72 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact79 : ¬(T1Space (sp2)) :=
  propLogic24 _ _ _ fact1 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact80 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic24 _ _ _ fact3 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact81 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic24 _ _ _ fact62 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact82 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic24 _ _ _ fact64 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact83 : ¬(T2Space (sp2)) :=
  propLogic24 _ _ _ fact66 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact84 : ¬(CompactSpace (sp2)) :=
  propLogic24 _ _ _ fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact85 : CountablyCompactSpace (sp2) :=
  propLogic25 _ _ _ Shared03.fact181 fact10 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact86 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact87 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic24 _ _ _ fact13 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact88 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic25 _ _ _ Shared03.fact174 fact72 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact89 : SequentialSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic73 _ _ Shared00.fact62 («conditional_rule.closed-extension-sequential» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact90 : SequentialSpace (sp2) :=
  propLogic25 _ _ _ Shared03.fact178 fact89 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact91 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic26 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact92 : ¬(FirstCountableTopology (sp2)) :=
  propLogic26 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact93 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact94 : TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic73 _ _ Shared00.fact63 («conditional_rule.closed-extension-countable-tightness» (X := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact95 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic25 _ _ _ Shared03.fact179 fact94 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
private theorem fact96 : T1Space (sp4) :=
  propLogic69 _ _ _ Shared00.fact51 Shared02.fact248 («conditional_rule.sum-t1» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact97 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic71 _ _ _ Shared02.fact254 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact98 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic71 _ _ _ Shared02.fact240 («conditional_rule.sum-kc-space» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact99 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic71 _ _ _ Shared02.fact242 («conditional_rule.sum-kc-square» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact100 : ¬(T2Space (sp4)) :=
  propLogic71 _ _ _ Shared02.fact252 («conditional_rule.sum-t2» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact101 : ¬(CompactSpace (sp4)) :=
  propLogic70 _ _ _ Shared00.fact59 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact102 : CountablyCompactSpace (sp4) :=
  propLogic69 _ _ _ Shared00.fact65 Shared02.fact236 («conditional_rule.sum-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact103 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic70 _ _ _ Shared00.fact55 («conditional_rule.sum-anticompact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact104 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic70 _ _ _ Shared00.fact68 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact105 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic71 _ _ _ Shared02.fact229 («conditional_rule.sum-coherent» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact106 : SequentialSpace (sp4) :=
  propLogic69 _ _ _ Shared00.fact62 Shared02.fact246 («conditional_rule.sum-sequential» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact107 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic71 _ _ _ Shared02.fact238 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact108 : ¬(FirstCountableTopology (sp4)) :=
  propLogic71 _ _ _ Shared02.fact237 («conditional_rule.sum-first-countable» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact109 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic70 _ _ _ Shared00.fact54 («conditional_rule.sum-sequentially-discrete» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact110 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic69 _ _ _ Shared00.fact63 Shared02.fact233 («conditional_rule.sum-countable-tightness» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact111 : T1Space (sp8) :=
  propLogic31 _ _ _ Shared02.fact247 Shared00.fact51 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact112 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic30 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact113 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic30 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact114 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic30 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact115 : ¬(T2Space (sp8)) :=
  propLogic30 _ _ _ Shared02.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact116 : ¬(CompactSpace (sp8)) :=
  propLogic29 _ _ _ Shared00.fact59 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact117 : CountablyCompactSpace (sp8) :=
  propLogic31 _ _ _ Shared02.fact235 Shared00.fact65 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact118 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic29 _ _ _ Shared00.fact55 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact119 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic29 _ _ _ Shared00.fact68 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact120 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic30 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact121 : SequentialSpace (sp8) :=
  propLogic31 _ _ _ Shared02.fact245 Shared00.fact62 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact122 : FrechetUrysohnSpace (sp8) :=
  propLogic31 _ _ _ Shared02.fact244 Shared00.fact61 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact123 : FirstCountableTopology (sp8) :=
  propLogic31 _ _ _ Shared02.fact243 Shared00.fact60 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact124 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic29 _ _ _ Shared00.fact54 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact125 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic31 _ _ _ Shared02.fact232 Shared00.fact63 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (ℕ → TopologyByExample.OmegaOne)))
private theorem fact126 : T1Space (sp5) :=
  propLogic25 _ _ _ Shared00.fact51 Shared01.fact32 («conditional_rule.sum-t1» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact127 : TopologyByExample.UniqueSequentialLimitsSpace (sp5) :=
  propLogic25 _ _ _ Shared00.fact69 Shared01.fact41 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact128 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact36 («conditional_rule.sum-kc-space» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact129 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic24 _ _ _ Shared01.fact37 («conditional_rule.sum-kc-square» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact130 : ¬(T2Space (sp5)) :=
  propLogic24 _ _ _ Shared01.fact40 («conditional_rule.sum-t2» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact131 : ¬(CompactSpace (sp5)) :=
  propLogic26 _ _ _ Shared00.fact59 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact132 : CountablyCompactSpace (sp5) :=
  propLogic25 _ _ _ Shared00.fact65 Shared01.fact31 («conditional_rule.sum-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact133 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact26 («conditional_rule.sum-anticompact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact134 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic26 _ _ _ Shared00.fact68 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact135 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact25 («conditional_rule.sum-coherent» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact136 : ¬(SequentialSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact34 («conditional_rule.sum-sequential» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact137 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact35 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact138 : ¬(FirstCountableTopology (sp5)) :=
  propLogic24 _ _ _ Shared01.fact33 («conditional_rule.sum-first-countable» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact139 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic26 _ _ _ Shared00.fact54 («conditional_rule.sum-sequentially-discrete» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact140 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact30 («conditional_rule.sum-countable-tightness» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact141 : T1Space (sp6) :=
  propLogic25 _ _ _ Shared00.fact51 Shared03.fact191 («conditional_rule.sum-t1» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact142 : TopologyByExample.UniqueSequentialLimitsSpace (sp6) :=
  propLogic25 _ _ _ Shared00.fact69 Shared02.fact89 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact143 : TopologyByExample.KCSpace (sp6) :=
  propLogic25 _ _ _ Shared00.fact57 Shared03.fact173 («conditional_rule.sum-kc-space» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact144 : TopologyByExample.KCSquare (sp6) :=
  propLogic25 _ _ _ Shared00.fact66 Shared02.fact81 («conditional_rule.sum-kc-square» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact145 : T2Space (sp6) :=
  propLogic25 _ _ _ Shared00.fact56 Shared03.fact172 («conditional_rule.sum-t2» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact146 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic24 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact147 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic25 _ _ _ Shared00.fact58 Shared03.fact174 («conditional_rule.sum-coherent» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact148 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic24 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (ℕ → TopologyByExample.OmegaOne)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact149 : TopologyByExample.KCSquare (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogic0 _ _ Shared01.fact143 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
-- 000000100000000: sum(double-ultrafilter, omega-one-power-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(T1Space ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(T2Space ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(CompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (CountablyCompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(SequentialSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) := ⟨fact2, fact4, fact5, fact6, fact7, fact9, fact11, fact12, fact14, fact15, fact16, fact17, fact18, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) = (fun i ↦ (64 : Nat).testBit i.val) :=
  Core.mk_realises 64 (dec_false fact2) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact9) (dec_true fact11) (dec_false fact12) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (64 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))), inferInstance, realises21⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.DoubleUltrafilter.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))), inferInstance, ?_⟩
    exact Core.mk_realises 64 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact22))
-- 000000100010001: sum(poset-two-zeros, sum(omega-one-power, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact23, fact24, fact25, fact26, fact27, fact29, fact31, fact32, fact34, fact35, fact37, fact39, fact41, fact42, fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17472 : Nat).testBit i.val) :=
  Core.mk_realises 17472 (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact29) (dec_true fact31) (dec_false fact32) (dec_false fact34) (dec_false fact35) (dec_true fact37) (dec_false fact39) (dec_false fact41) (dec_false fact42) (dec_true fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17472 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises23⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17472 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact29)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact44))
-- 000000100011101: sum(omega-one-power, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(T1Space ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CountablyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FrechetUrysohnSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (23616 : Nat).testBit i.val) :=
  Core.mk_realises 23616 (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_true fact55) (dec_true fact56) (dec_true fact57) (dec_false fact58) (dec_true fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23616 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises25⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 23616 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact55)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact56)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact59))
-- 000000100100000: sum(long-circle, omega-one-power-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) := ⟨fact60, fact61, fact63, fact65, fact67, fact68, fact69, fact70, fact71, fact73, fact74, fact75, fact76, fact77, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) = (fun i ↦ (576 : Nat).testBit i.val) :=
  Core.mk_realises 576 (dec_false fact60) (dec_false fact61) (dec_false fact63) (dec_false fact65) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_true fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (576 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))), inferInstance, realises26⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))), inferInstance, ?_⟩
    exact Core.mk_realises 576 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact78))
-- 000000100110001: sum(franklin-compact, omega-one-power-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) := ⟨fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact90, fact91, fact92, fact93, fact95⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) = (fun i ↦ (17984 : Nat).testBit i.val) :=
  Core.mk_realises 17984 (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact85) (dec_false fact86) (dec_false fact87) (dec_true fact88) (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_true fact95)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17984 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))), inferInstance, realises28⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))), inferInstance, ?_⟩
    exact Core.mk_realises 17984 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact87)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact88)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact95))
-- 100000100010001: sum(omega-one-power, sum(telophase, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (T1Space ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CountablyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17473 : Nat).testBit i.val) :=
  Core.mk_realises 17473 (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17473 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises78⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17473 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact109)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact110))
-- 100000100011101: sum(telophase, omega-one-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (T1Space ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne))) := ⟨fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne)) = (fun i ↦ (23617 : Nat).testBit i.val) :=
  Core.mk_realises 23617 (dec_true fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_true fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_true fact121) (dec_true fact122) (dec_true fact123) (dec_false fact124) (dec_true fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23617 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne)), inferInstance, realises80⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (ℕ → TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 23617 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact121)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact122)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact124)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact125))
-- 110000100000000: sum(omega-one-power, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (T1Space ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (CountablyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (67 : Nat).testBit i.val) :=
  Core.mk_realises 67 (dec_true fact126) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_true fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (67 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises114⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 67 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact126)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact131)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact140))
-- 111110100110001: sum(omega-one-power, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (T1Space ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSquare ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (T2Space ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CountablyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CoherentSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact141, fact142, fact143, fact144, fact145, fact28, fact30, fact146, fact33, fact147, fact36, fact38, fact40, fact148, fact43⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18015 : Nat).testBit i.val) :=
  Core.mk_realises 18015 (dec_true fact141) (dec_true fact142) (dec_true fact143) (dec_true fact144) (dec_true fact145) (dec_false fact28) (dec_true fact30) (dec_false fact146) (dec_false fact33) (dec_true fact147) (dec_true fact36) (dec_false fact38) (dec_false fact40) (dec_false fact148) (dec_true fact43)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18015 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises152⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18015 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact141)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact142)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact143)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact144)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact147)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact148)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact43))
-- 111110101100000: omega-one-times-successor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (T1Space (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSquare (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (T2Space (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (¬(CompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (CountablyCompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (¬(SequentialSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(FirstCountableTopology (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) := ⟨Shared01.fact135, Shared01.fact161, Shared01.fact144, fact149, Shared01.fact143, Shared01.fact147, Shared01.fact149, Shared01.fact142, Shared01.fact159, Shared01.fact145, Shared01.fact151, Shared01.fact152, Shared01.fact150, Shared01.fact160, Shared01.fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) = (fun i ↦ (863 : Nat).testBit i.val) :=
  Core.mk_realises 863 (dec_true Shared01.fact135) (dec_true Shared01.fact161) (dec_true Shared01.fact144) (dec_true fact149) (dec_true Shared01.fact143) (dec_false Shared01.fact147) (dec_true Shared01.fact149) (dec_false Shared01.fact142) (dec_true Shared01.fact159) (dec_true Shared01.fact145) (dec_false Shared01.fact151) (dec_false Shared01.fact152) (dec_false Shared01.fact150) (dec_false Shared01.fact160) (dec_false Shared01.fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (863 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne), inferInstance, realises155⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne), inferInstance, ?_⟩
    exact Core.mk_realises 863 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact135)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.fact161)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.fact144)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact149)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared01.fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact147)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact142)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact159)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact160)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact148))
end TopologyByExample.Slices.WeakSeparation.Witnesses
