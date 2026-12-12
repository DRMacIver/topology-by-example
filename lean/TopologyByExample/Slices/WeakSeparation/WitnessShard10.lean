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
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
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
import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OmegaOneTimesSuccessor
public import TopologyByExample.Spaces.OpcArensFort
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
private noncomputable abbrev sp1 := (TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))
private noncomputable abbrev sp2 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp3 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp4 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp5 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp6 := (OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp7 := (ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp8 := (TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)
private noncomputable abbrev sp10 := TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne
private noncomputable abbrev sp11 := OnePoint TopologyByExample.ArensFort
private noncomputable abbrev sp12 := ℕ → TopologyByExample.OmegaOne
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty (sp12) := by
  have h3 : Nonempty (sp12) := inferInstance
  exact h3
private theorem fact1 : ¬(T1Space (sp9)) :=
  have _h4 : Nonempty (sp12) := condition0
  propLogic81 _ («conditional_rule.closed-extension-not-t1» (X := (sp12)))
private theorem fact2 : ¬(T1Space (sp1)) :=
  propLogic38 _ _ _ fact1 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact3 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp9)) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp9)))
private theorem fact4 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic38 _ _ _ fact3 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact5 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h13 : Nonempty (sp12) := condition0
  propLogic81 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp12)))
private theorem fact6 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic38 _ _ _ fact5 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact7 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (sp9)))
private theorem fact8 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic38 _ _ _ fact7 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact9 : ¬(T2Space (sp9)) :=
  have _h22 : Nonempty (sp12) := condition0
  propLogic81 _ («conditional_rule.closed-extension-not-t2» (X := (sp12)))
private theorem fact10 : ¬(T2Space (sp1)) :=
  propLogic38 _ _ _ fact9 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact11 : ¬(CompactSpace (sp12)) :=
  propLogic83 _ _ Shared02.fact142 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact12 : ¬(CompactSpace (sp9)) :=
  propLogic45 _ _ fact11 («conditional_rule.closed-extension-compact» (X := (sp12)))
private theorem fact13 : ¬(CompactSpace (sp1)) :=
  propLogic38 _ _ _ fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact14 : SeqCompactSpace (sp12) :=
  propLogic84 _ _ Shared02.fact148 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact15 : CountablyCompactSpace (sp12) :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (sp12)))
private theorem fact16 : CountablyCompactSpace (sp9) :=
  propLogic42 _ _ fact15 («conditional_rule.closed-extension-countably-compact» (X := (sp12)))
private theorem fact17 : CountablyCompactSpace (sp1) :=
  propLogic36 _ _ _ Shared03.fact62 fact16 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact18 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic37 _ _ _ Shared03.fact56 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact19 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic85 _ _ _ Shared02.fact142 («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact20 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic45 _ _ fact19 («conditional_rule.closed-extension-locally-compact» (X := (sp12)))
private theorem fact21 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic38 _ _ _ fact20 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact22 : T2Space (sp12) :=
  propLogic84 _ _ Shared02.fact150 («conditional_rule.countable-power-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact23 : TopologyByExample.KCSpace (sp12) :=
  propLogic3 _ _ fact22 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp12)))
private theorem fact24 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp12)))
private theorem fact25 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic42 _ _ fact24 («conditional_rule.closed-extension-coherent» (X := (sp12)))
private theorem fact26 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic36 _ _ _ Shared03.fact59 fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact27 : FirstCountableTopology (sp12) :=
  propLogic84 _ _ Shared02.fact146 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact28 : FrechetUrysohnSpace (sp12) :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp12)))
private theorem fact29 : SequentialSpace (sp12) :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp12)))
private theorem fact30 : SequentialSpace (sp9) :=
  propLogic82 _ _ fact29 («conditional_rule.closed-extension-sequential» (X := (sp12)))
private theorem fact31 : SequentialSpace (sp1) :=
  propLogic36 _ _ _ Shared03.fact60 fact30 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact32 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic37 _ _ _ Shared03.fact65 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact33 : ¬(FirstCountableTopology (sp1)) :=
  propLogic37 _ _ _ Shared03.fact66 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact34 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic37 _ _ _ Shared03.fact73 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact35 : TopologyByExample.CountablyTightSpace (sp12) :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (sp12)))
private theorem fact36 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic82 _ _ fact35 («conditional_rule.closed-extension-countable-tightness» (X := (sp12)))
private theorem fact37 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic36 _ _ _ Shared03.fact61 fact36 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition38 : Nontrivial TopologyByExample.OmegaOne := by
  have h82 : Nontrivial TopologyByExample.OmegaOne := inferInstance
  exact h82
private theorem fact39 : TopologyByExample.HasNontrivialConvergentSequence (sp12) :=
  have _h83 : Nontrivial TopologyByExample.OmegaOne := condition38
  propLogic44 _ («conditional_rule.countable-power-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)))
private theorem fact40 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic82 _ _ fact39 («conditional_rule.closed-extension-has-nontrivial-convergent-sequence» (X := (sp12)))
private theorem fact41 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic51 _ _ fact40 (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (sp9)))
private theorem fact42 : FrechetUrysohnSpace (sp9) :=
  propLogic82 _ _ fact28 («conditional_rule.closed-extension-frechet-urysohn» (X := (sp12)))
private theorem fact43 : FirstCountableTopology (sp9) :=
  propLogic42 _ _ fact27 («conditional_rule.closed-extension-first-countable» (X := (sp12)))
private theorem fact44 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic61 _ _ fact40 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (sp9)))
private theorem fact45 : ¬(T1Space (sp3)) :=
  propLogic37 _ _ _ Shared03.fact117 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact46 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic37 _ _ _ Shared03.fact119 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact47 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic37 _ _ _ Shared03.fact108 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact48 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic37 _ _ _ Shared03.fact109 («conditional_rule.sum-kc-square» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact49 : ¬(T2Space (sp3)) :=
  propLogic37 _ _ _ Shared03.fact118 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty TopologyByExample.OmegaOne := by
  have h105 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nonempty (OnePoint TopologyByExample.OmegaOne) := by
  have h107 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  exact h107
private theorem fact52 : ¬(CompactSpace (sp10)) :=
  have _h106 : Nonempty TopologyByExample.OmegaOne := condition50
  have _h108 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition51
  propLogic12 _ _ _ Shared02.fact142 («conditional_rule.product-compact» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact53 : ¬(CompactSpace (sp3)) :=
  propLogic38 _ _ _ fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact54 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic44 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact55 : CountablyCompactSpace (sp10) :=
  propLogic86 _ _ _ _ _ Shared02.fact144 fact54 («conditional_rule.product-countably-compact-compact-factor» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact56 : CountablyCompactSpace (sp3) :=
  propLogic36 _ _ _ Shared03.fact104 fact55 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact57 : T1Space TopologyByExample.OmegaOne :=
  propLogic3 _ _ Shared02.fact150 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact58 : T1Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic42 _ _ fact57 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact59 : T1Space (sp10) :=
  propLogic22 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact60 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact61 : WeaklyLocallyCompactSpace (sp10) :=
  propLogic22 _ _ _ Shared02.fact152 fact60 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact62 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
private theorem fact63 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
private theorem fact64 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
private theorem fact65 : ¬(DiscreteTopology (sp10)) :=
  have _h134 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition51
  propLogic21 _ _ fact64 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact66 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic55 _ _ _ _ fact59 fact61 fact65 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (sp10)))
private theorem fact67 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic38 _ _ _ fact66 («conditional_rule.sum-anticompact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact68 : TopologyByExample.SoberSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic54 _ _ _ _ _ _ _ _ _ _ Shared02.fact150 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OmegaOne)))
private theorem fact69 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ Shared02.fact154 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact70 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic52 _ _ _ _ Shared02.fact151 fact69 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact71 : LocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ fact68 fact70 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact72 : LocallyCompactSpace (sp10) :=
  propLogic22 _ _ _ Shared02.fact154 fact71 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact73 : LocallyCompactSpace (sp3) :=
  propLogic36 _ _ _ Shared03.fact110 fact72 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact74 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic37 _ _ _ Shared03.fact97 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact75 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
private theorem fact76 : ¬(SequentialSpace (sp10)) :=
  have _h154 : Nonempty TopologyByExample.OmegaOne := condition50
  have _h155 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition51
  propLogic23 _ _ _ fact75 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact77 : ¬(SequentialSpace (sp3)) :=
  propLogic38 _ _ _ fact76 («conditional_rule.sum-sequential» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact78 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp10)))
private theorem fact79 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic38 _ _ _ fact78 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact80 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic18 _ _ _ Shared02.fact144 Shared02.fact142 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact81 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic53 _ _ _ fact57 fact80 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact82 : ¬(FirstCountableTopology (sp10)) :=
  have _h168 : Nonempty TopologyByExample.OmegaOne := condition50
  propLogic21 _ _ fact81 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact83 : ¬(FirstCountableTopology (sp3)) :=
  propLogic38 _ _ _ fact82 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact84 : TopologyByExample.HasNontrivialConvergentSequence (sp10) :=
  have _h174 : Nonempty TopologyByExample.OmegaOne := condition50
  have _h175 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition51
  propLogic87 _ _ _ Shared02.fact149 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact85 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic61 _ _ fact84 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (sp10)))
private theorem fact86 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic38 _ _ _ fact85 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact87 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h182 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h181 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic62 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) fact87 fact81 h182
  exact h181
private theorem fact89 : ¬(TopologyByExample.CountablyTightSpace (sp10)) :=
  have _h183 : Nonempty TopologyByExample.OmegaOne := condition50
  have _h184 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition51
  propLogic23 _ _ _ fact88 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact90 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic38 _ _ _ fact89 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact91 : ¬(T1Space (sp0)) :=
  propLogic37 _ _ _ Shared01.fact209 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact92 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic37 _ _ _ Shared00.fact102 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact93 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic37 _ _ _ Shared00.fact85 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact94 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic37 _ _ _ Shared00.fact89 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact95 : ¬(T2Space (sp0)) :=
  propLogic37 _ _ _ Shared00.fact101 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact96 : ¬(CompactSpace (sp0)) :=
  propLogic38 _ _ _ fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact97 : CountablyCompactSpace (sp0) :=
  propLogic36 _ _ _ Shared01.fact200 fact55 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact98 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic37 _ _ _ Shared00.fact57 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact99 : LocallyCompactSpace (sp0) :=
  propLogic36 _ _ _ Shared00.fact93 fact72 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact100 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic79 _ _ _ Shared02.fact150 Shared02.fact152 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact101 : T2Space (sp10) :=
  propLogic22 _ _ _ Shared02.fact150 fact100 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact102 : TopologyByExample.KCSpace (sp10) :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp10)))
private theorem fact103 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp10)))
private theorem fact104 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic36 _ _ _ Shared00.fact58 fact103 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact105 : ¬(SequentialSpace (sp0)) :=
  propLogic38 _ _ _ fact76 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact106 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic38 _ _ _ fact78 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact107 : ¬(FirstCountableTopology (sp0)) :=
  propLogic38 _ _ _ fact82 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact108 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic37 _ _ _ Shared00.fact99 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact109 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic38 _ _ _ fact89 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact110 : ¬(T1Space (sp2)) :=
  propLogic37 _ _ _ Shared01.fact209 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact111 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic37 _ _ _ Shared00.fact102 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact112 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic37 _ _ _ Shared00.fact85 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact113 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic37 _ _ _ Shared00.fact89 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact114 : ¬(T2Space (sp2)) :=
  propLogic37 _ _ _ Shared00.fact101 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact115 : CompactSpace (sp2) :=
  propLogic36 _ _ _ Shared01.fact193 Shared01.fact151 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact116 : CountablyCompactSpace (sp2) :=
  propLogic36 _ _ _ Shared01.fact200 Shared01.fact156 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact117 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic37 _ _ _ Shared00.fact57 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact118 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic38 _ _ _ Shared01.fact171 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact119 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic36 _ _ _ Shared00.fact58 Shared01.fact150 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact120 : ¬(SequentialSpace (sp2)) :=
  propLogic38 _ _ _ Shared01.fact174 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact121 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic38 _ _ _ Shared01.fact164 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact122 : ¬(FirstCountableTopology (sp2)) :=
  propLogic38 _ _ _ Shared01.fact163 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact123 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic37 _ _ _ Shared00.fact99 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact124 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic36 _ _ _ Shared01.fact196 Shared01.fact155 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact125 : T1Space (sp4) :=
  propLogic36 _ _ _ Shared00.fact311 fact59 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact126 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact313 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact127 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact303 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact128 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic37 _ _ _ Shared00.fact304 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact129 : ¬(T2Space (sp4)) :=
  propLogic37 _ _ _ Shared00.fact312 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact130 : ¬(CompactSpace (sp4)) :=
  propLogic38 _ _ _ fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact131 : CountablyCompactSpace (sp4) :=
  propLogic36 _ _ _ Shared00.fact300 fact55 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact132 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic38 _ _ _ fact66 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact133 : LocallyCompactSpace (sp4) :=
  propLogic36 _ _ _ Shared00.fact305 fact72 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact134 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact293 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact135 : ¬(SequentialSpace (sp4)) :=
  propLogic38 _ _ _ fact76 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact136 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic38 _ _ _ fact78 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact137 : ¬(FirstCountableTopology (sp4)) :=
  propLogic38 _ _ _ fact82 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact138 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic38 _ _ _ fact85 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact139 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic38 _ _ _ fact89 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact140 : T1Space (sp5) :=
  propLogic67 _ _ _ Shared02.fact200 fact59 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact141 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic66 _ _ _ Shared02.fact204 («conditional_rule.sum-unique-sequential-limits» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact142 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact39 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact143 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic66 _ _ _ Shared01.fact52 («conditional_rule.sum-kc-square» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact144 : ¬(T2Space (sp5)) :=
  propLogic66 _ _ _ Shared02.fact203 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact145 : ¬(CompactSpace (sp5)) :=
  propLogic65 _ _ _ fact52 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact146 : CountablyCompactSpace (sp5) :=
  propLogic67 _ _ _ Shared01.fact48 fact55 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact147 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact40 («conditional_rule.sum-anticompact» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact148 : LocallyCompactSpace (sp5) :=
  propLogic67 _ _ _ Shared02.fact196 fact72 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact149 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic67 _ _ _ Shared02.fact171 fact103 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact150 : ¬(SequentialSpace (sp5)) :=
  propLogic65 _ _ _ fact76 («conditional_rule.sum-sequential» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact151 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic65 _ _ _ fact78 («conditional_rule.sum-frechet-urysohn» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact152 : ¬(FirstCountableTopology (sp5)) :=
  propLogic65 _ _ _ fact82 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact153 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact56 («conditional_rule.sum-sequentially-discrete» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact154 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic65 _ _ _ fact89 («conditional_rule.sum-countable-tightness» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact155 : T1Space (sp6) :=
  propLogic36 _ _ _ Shared02.fact55 Shared01.fact147 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact156 : TopologyByExample.UniqueSequentialLimitsSpace (sp6) :=
  propLogic36 _ _ _ Shared02.fact56 Shared01.fact179 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact157 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic38 _ _ _ Shared01.fact148 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact158 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic38 _ _ _ Shared01.fact165 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact159 : ¬(T2Space (sp6)) :=
  propLogic38 _ _ _ Shared01.fact177 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact160 : CompactSpace (sp6) :=
  propLogic36 _ _ _ Shared02.fact33 Shared01.fact151 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact161 : CountablyCompactSpace (sp6) :=
  propLogic36 _ _ _ Shared02.fact41 Shared01.fact156 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact162 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic37 _ _ _ Shared02.fact31 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact163 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic38 _ _ _ Shared01.fact171 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact164 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic36 _ _ _ Shared02.fact32 Shared01.fact150 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact165 : ¬(SequentialSpace (sp6)) :=
  propLogic37 _ _ _ Shared02.fact46 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact166 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic37 _ _ _ Shared02.fact47 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact167 : ¬(FirstCountableTopology (sp6)) :=
  propLogic37 _ _ _ Shared02.fact45 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact168 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic37 _ _ _ Shared02.fact54 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact169 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic37 _ _ _ Shared02.fact40 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact170 : T1Space (sp12) :=
  propLogic84 _ _ fact57 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact171 : T1Space (sp7) :=
  propLogic36 _ _ _ fact170 Shared03.fact74 («conditional_rule.sum-t1» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact172 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ Shared02.fact151 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OmegaOne)))
private theorem fact173 : TopologyByExample.UniqueSequentialLimitsSpace (sp12) :=
  propLogic84 _ _ fact172 («conditional_rule.countable-power-unique-sequential-limits» (X := (TopologyByExample.OmegaOne)))
private theorem fact174 : TopologyByExample.UniqueSequentialLimitsSpace (sp7) :=
  propLogic36 _ _ _ fact173 Shared03.fact75 («conditional_rule.sum-unique-sequential-limits» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact175 : TopologyByExample.KCSpace (sp7) :=
  propLogic36 _ _ _ fact23 Shared03.fact58 («conditional_rule.sum-kc-space» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact176 : TopologyByExample.KCSquare (sp12) :=
  propLogic3 _ _ fact22 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (sp12)))
private theorem fact177 : TopologyByExample.KCSquare (sp7) :=
  propLogic36 _ _ _ fact176 Shared03.fact67 («conditional_rule.sum-kc-square» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact178 : T2Space (sp7) :=
  propLogic36 _ _ _ fact22 Shared03.fact57 («conditional_rule.sum-t2» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact179 : ¬(CompactSpace (sp7)) :=
  propLogic37 _ _ _ fact11 («conditional_rule.sum-compact» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact180 : CountablyCompactSpace (sp7) :=
  propLogic36 _ _ _ fact15 Shared03.fact62 («conditional_rule.sum-countably-compact» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact181 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic38 _ _ _ Shared03.fact56 («conditional_rule.sum-anticompact» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact182 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic37 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact183 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic36 _ _ _ fact24 Shared03.fact59 («conditional_rule.sum-coherent» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact184 : SequentialSpace (sp7) :=
  propLogic36 _ _ _ fact29 Shared03.fact60 («conditional_rule.sum-sequential» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact185 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic38 _ _ _ Shared03.fact65 («conditional_rule.sum-frechet-urysohn» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact186 : ¬(FirstCountableTopology (sp7)) :=
  propLogic38 _ _ _ Shared03.fact66 («conditional_rule.sum-first-countable» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact187 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic38 _ _ _ Shared03.fact73 («conditional_rule.sum-sequentially-discrete» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact188 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic36 _ _ _ fact35 Shared03.fact61 («conditional_rule.sum-countable-tightness» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact189 : T1Space (sp8) :=
  propLogic67 _ _ _ Shared03.fact184 fact170 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact190 : TopologyByExample.UniqueSequentialLimitsSpace (sp8) :=
  propLogic67 _ _ _ Shared01.fact134 fact173 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact191 : TopologyByExample.KCSpace (sp8) :=
  propLogic67 _ _ _ Shared01.fact118 fact23 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact192 : TopologyByExample.KCSquare (sp8) :=
  propLogic67 _ _ _ Shared01.fact128 fact176 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact193 : T2Space (sp8) :=
  propLogic67 _ _ _ Shared03.fact164 fact22 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact194 : ¬(CompactSpace (sp8)) :=
  propLogic65 _ _ _ fact11 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact195 : CountablyCompactSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact162 fact15 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact196 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic66 _ _ _ Shared03.fact148 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact197 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic65 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact198 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic67 _ _ _ Shared01.fact119 fact24 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact199 : SequentialSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact157 fact29 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact200 : FrechetUrysohnSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact156 fact28 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact201 : ¬(FirstCountableTopology (sp8)) :=
  propLogic66 _ _ _ Shared03.fact167 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact202 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic66 _ _ _ Shared03.fact181 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact203 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact158 fact35 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact204 : ¬(TopologyByExample.AnticompactSpace (sp12)) :=
  propLogic51 _ _ fact39 (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (sp12)))
private theorem fact205 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp12)) :=
  propLogic61 _ _ fact39 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (sp12)))
private theorem fact206 : TopologyByExample.UniqueSequentialLimitsSpace (sp10) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp10)))
private theorem fact207 : TopologyByExample.KCSquare (sp10) :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (sp10)))
-- 000000100110001: sum(franklin-compact, omega-one-power-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) := ⟨fact2, fact4, fact6, fact8, fact10, fact13, fact17, fact18, fact21, fact26, fact31, fact32, fact33, fact34, fact37⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) = (fun i ↦ (17984 : Nat).testBit i.val) :=
  Core.mk_realises 17984 (dec_false fact2) (dec_false fact4) (dec_false fact6) (dec_false fact8) (dec_false fact10) (dec_false fact13) (dec_true fact17) (dec_false fact18) (dec_false fact21) (dec_true fact26) (dec_true fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_true fact37)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17984 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))), inferInstance, realises30⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))), inferInstance, ?_⟩
    exact Core.mk_realises 17984 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact26)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact37))
-- 000000100111101: omega-one-power-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(T1Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) ∧ (SequentialSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) := ⟨fact1, fact3, fact5, fact7, fact9, fact12, fact16, fact41, fact20, fact25, fact30, fact42, fact43, fact44, fact36⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) = (fun i ↦ (24128 : Nat).testBit i.val) :=
  Core.mk_realises 24128 (dec_false fact1) (dec_false fact3) (dec_false fact5) (dec_false fact7) (dec_false fact9) (dec_false fact12) (dec_true fact16) (dec_false fact41) (dec_false fact20) (dec_true fact25) (dec_true fact30) (dec_true fact42) (dec_true fact43) (dec_false fact44) (dec_true fact36)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24128 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)), inferInstance, realises32⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 24128 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact25)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact30)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact36))
-- 000000101000000: sum(poset-two-zeros, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨fact45, fact46, fact47, fact48, fact49, fact53, fact56, fact67, fact73, fact74, fact77, fact79, fact83, fact86, fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (320 : Nat).testBit i.val) :=
  Core.mk_realises 320 (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact53) (dec_true fact56) (dec_false fact67) (dec_true fact73) (dec_false fact74) (dec_false fact77) (dec_false fact79) (dec_false fact83) (dec_false fact86) (dec_false fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (320 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises33⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 320 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact90))
-- 000000101100000: sum(either-or, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact104, fact105, fact106, fact107, fact108, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (832 : Nat).testBit i.val) :=
  Core.mk_realises 832 (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_true fact97) (dec_false fact98) (dec_true fact99) (dec_true fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (832 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises38⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 832 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact99)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact109))
-- 000001100100001: sum(either-or, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (16992 : Nat).testBit i.val) :=
  Core.mk_realises 16992 (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_true fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_true fact124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16992 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, realises51⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, ?_⟩
    exact Core.mk_realises 16992 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact114)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact115)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact118)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact124))
-- 100000101000000: sum(telophase, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (321 : Nat).testBit i.val) :=
  Core.mk_realises 321 (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_true fact131) (dec_false fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (321 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises96⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 321 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact130)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact132)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact139))
-- 100000101100000: sum(cofinite-naturals, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (833 : Nat).testBit i.val) :=
  Core.mk_realises 833 (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_true fact146) (dec_false fact147) (dec_true fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (833 : Nat).testBit i.val) := by
  first
  | exact ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises101⟩
  | let smallEquiv := (equivShrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 833 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact141)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact145)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact147)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact148)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact153)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact154))
-- 110001100100000: sum(long-circle, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (611 : Nat).testBit i.val) :=
  Core.mk_realises 611 (dec_true fact155) (dec_true fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_true fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (611 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, realises149⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, ?_⟩
    exact Core.mk_realises 611 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact155)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact156)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact159)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact160)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact161)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact162)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact163)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact164)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact165)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact166)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact167)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact168)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact169))
-- 110001100100001: opc-arens-fort
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (T1Space (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSquare (OnePoint TopologyByExample.ArensFort))) ∧ (¬(T2Space (OnePoint TopologyByExample.ArensFort))) ∧ (CompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (CountablyCompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.ArensFort)) := ⟨Shared01.fact147, Shared01.fact179, Shared01.fact148, Shared01.fact165, Shared01.fact177, Shared01.fact151, Shared01.fact156, Shared01.fact149, Shared01.fact171, Shared01.fact150, Shared01.fact174, Shared01.fact164, Shared01.fact163, Shared01.fact176, Shared01.fact155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (OnePoint TopologyByExample.ArensFort) = (fun i ↦ (16995 : Nat).testBit i.val) :=
  Core.mk_realises 16995 (dec_true Shared01.fact147) (dec_true Shared01.fact179) (dec_false Shared01.fact148) (dec_false Shared01.fact165) (dec_false Shared01.fact177) (dec_true Shared01.fact151) (dec_true Shared01.fact156) (dec_false Shared01.fact149) (dec_false Shared01.fact171) (dec_true Shared01.fact150) (dec_false Shared01.fact174) (dec_false Shared01.fact164) (dec_false Shared01.fact163) (dec_false Shared01.fact176) (dec_true Shared01.fact155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16995 : Nat).testBit i.val) := by
  first
  | exact ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, realises150⟩
  | let smallEquiv := (equivShrink.{0} (OnePoint TopologyByExample.ArensFort)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (OnePoint TopologyByExample.ArensFort), inferInstance, ?_⟩
    exact Core.mk_realises 16995 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact147)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.fact179)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact148)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.fact165)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.fact177)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact151)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact156)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact171)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact174)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact164)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.fact163)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact176)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.fact155))
-- 111110100110001: sum(omega-one-power, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness202 : (T1Space ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSquare ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (T2Space ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CountablyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CoherentSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact171, fact174, fact175, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises202 : Core.studyRow ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18015 : Nat).testBit i.val) :=
  Core.mk_realises 18015 (dec_true fact171) (dec_true fact174) (dec_true fact175) (dec_true fact177) (dec_true fact178) (dec_false fact179) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_true fact183) (dec_true fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_true fact188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18015 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises202⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18015 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact171)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact174)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact175)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact177)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact178)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact179)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact180)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact181)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact182)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact183)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact184)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact185)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact186)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact187)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact188))
-- 111110100111001: sum(fort-two-to-c, omega-one-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness203 : (T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) := ⟨fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises203 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)) = (fun i ↦ (20063 : Nat).testBit i.val) :=
  Core.mk_realises 20063 (dec_true fact189) (dec_true fact190) (dec_true fact191) (dec_true fact192) (dec_true fact193) (dec_false fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_true fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_true fact203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20063 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)), inferInstance, realises203⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 20063 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact189)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact190)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact191)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact192)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact193)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact194)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact195)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact196)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact197)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact198)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact199)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact200)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact201)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact202)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact203))
-- 111110100111101: omega-one-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness204 : (T1Space (ℕ → TopologyByExample.OmegaOne)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSquare (ℕ → TopologyByExample.OmegaOne)) ∧ (T2Space (ℕ → TopologyByExample.OmegaOne)) ∧ (¬(CompactSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.AnticompactSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (SequentialSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (FrechetUrysohnSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (FirstCountableTopology (ℕ → TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.OmegaOne)) := ⟨fact170, fact173, fact23, fact176, fact22, fact11, fact15, fact204, fact19, fact24, fact29, fact28, fact27, fact205, fact35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises204 : Core.studyRow (ℕ → TopologyByExample.OmegaOne) = (fun i ↦ (24159 : Nat).testBit i.val) :=
  Core.mk_realises 24159 (dec_true fact170) (dec_true fact173) (dec_true fact23) (dec_true fact176) (dec_true fact22) (dec_false fact11) (dec_true fact15) (dec_false fact204) (dec_false fact19) (dec_true fact24) (dec_true fact29) (dec_true fact28) (dec_true fact27) (dec_false fact205) (dec_true fact35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24159 : Nat).testBit i.val) := by
  first
  | exact ⟨(ℕ → TopologyByExample.OmegaOne), inferInstance, realises204⟩
  | let smallEquiv := (equivShrink.{0} (ℕ → TopologyByExample.OmegaOne)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (ℕ → TopologyByExample.OmegaOne), inferInstance, ?_⟩
    exact Core.mk_realises 24159 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact170)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact173)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact23)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact176)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact204)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact29)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact28)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact205)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact35))
-- 111110101100000: omega-one-times-successor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (T1Space (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSquare (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (T2Space (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (¬(CompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (CountablyCompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (¬(SequentialSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(FirstCountableTopology (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) := ⟨fact59, fact206, fact102, fact207, fact101, fact52, fact55, fact66, fact72, fact103, fact76, fact78, fact82, fact85, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) = (fun i ↦ (863 : Nat).testBit i.val) :=
  Core.mk_realises 863 (dec_true fact59) (dec_true fact206) (dec_true fact102) (dec_true fact207) (dec_true fact101) (dec_false fact52) (dec_true fact55) (dec_false fact66) (dec_true fact72) (dec_true fact103) (dec_false fact76) (dec_false fact78) (dec_false fact82) (dec_false fact85) (dec_false fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (863 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne), inferInstance, realises205⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne), inferInstance, ?_⟩
    exact Core.mk_realises 863 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact59)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact206)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact207)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact72)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact89))
end TopologyByExample.Slices.WeakSeparation.Witnesses
