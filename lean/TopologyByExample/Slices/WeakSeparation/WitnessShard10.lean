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
import TopologyByExample.Theorems.WeaklyLindelof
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
  propLogic80 _ («conditional_rule.closed-extension-not-t1» (X := (sp12)))
private theorem fact2 : ¬(T1Space (sp1)) :=
  propLogic39 _ _ _ fact1 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact3 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp9)) :=
  propLogic12 _ _ fact1 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp9)))
private theorem fact4 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic39 _ _ _ fact3 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact5 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h13 : Nonempty (sp12) := condition0
  propLogic80 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp12)))
private theorem fact6 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic39 _ _ _ fact5 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact7 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic12 _ _ fact5 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (sp9)))
private theorem fact8 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic39 _ _ _ fact7 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact9 : ¬(T2Space (sp9)) :=
  have _h22 : Nonempty (sp12) := condition0
  propLogic80 _ («conditional_rule.closed-extension-not-t2» (X := (sp12)))
private theorem fact10 : ¬(T2Space (sp1)) :=
  propLogic39 _ _ _ fact9 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact11 : ¬(CompactSpace (sp12)) :=
  propLogic83 _ _ Shared02.fact92 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact12 : ¬(CompactSpace (sp9)) :=
  propLogic81 _ _ fact11 («conditional_rule.closed-extension-compact» (X := (sp12)))
private theorem fact13 : ¬(CompactSpace (sp1)) :=
  propLogic39 _ _ _ fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h36 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h35 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic32 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) Shared02.fact83 Shared02.fact96 h36
    exact h35
private theorem fact15 : SeqCompactSpace (sp12) :=
  propLogic84 _ _ fact14 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact16 : CountablyCompactSpace (sp12) :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (sp12)))
private theorem fact17 : CountablyCompactSpace (sp9) :=
  propLogic26 _ _ fact16 («conditional_rule.closed-extension-countably-compact» (X := (sp12)))
private theorem fact18 : CountablyCompactSpace (sp1) :=
  propLogic38 _ _ _ Shared03.fact100 fact17 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact19 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic40 _ _ _ Shared03.fact94 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact20 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic85 _ _ _ Shared02.fact92 («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact21 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic81 _ _ fact20 («conditional_rule.closed-extension-locally-compact» (X := (sp12)))
private theorem fact22 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic39 _ _ _ fact21 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact23 : T2Space (sp12) :=
  propLogic84 _ _ Shared02.fact84 («conditional_rule.countable-power-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact24 : TopologyByExample.KCSpace (sp12) :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp12)))
private theorem fact25 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic0 _ _ fact24 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp12)))
private theorem fact26 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic26 _ _ fact25 («conditional_rule.closed-extension-coherent» (X := (sp12)))
private theorem fact27 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic38 _ _ _ Shared03.fact97 fact26 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact28 : FirstCountableTopology (sp12) :=
  propLogic84 _ _ Shared02.fact86 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact29 : FrechetUrysohnSpace (sp12) :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp12)))
private theorem fact30 : SequentialSpace (sp12) :=
  propLogic1 _ _ fact29 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp12)))
private theorem fact31 : SequentialSpace (sp9) :=
  propLogic82 _ _ fact30 («conditional_rule.closed-extension-sequential» (X := (sp12)))
private theorem fact32 : SequentialSpace (sp1) :=
  propLogic38 _ _ _ Shared03.fact98 fact31 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact33 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic40 _ _ _ Shared03.fact103 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact34 : ¬(FirstCountableTopology (sp1)) :=
  propLogic40 _ _ _ Shared03.fact104 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact35 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic40 _ _ _ Shared03.fact111 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact36 : TopologyByExample.CountablyTightSpace (sp12) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (sp12)))
private theorem fact37 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic82 _ _ fact36 («conditional_rule.closed-extension-countable-tightness» (X := (sp12)))
private theorem fact38 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic38 _ _ _ Shared03.fact99 fact37 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition39 : Nontrivial TopologyByExample.OmegaOne := by
  have h84 : Nontrivial TopologyByExample.OmegaOne := inferInstance
  exact h84
private theorem fact40 : TopologyByExample.HasNontrivialConvergentSequence (sp12) :=
  have _h85 : Nontrivial TopologyByExample.OmegaOne := condition39
  propLogic21 _ («conditional_rule.countable-power-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)))
private theorem fact41 : ¬(TopologyByExample.AnticompactSpace (sp12)) :=
  propLogic19 _ _ fact40 (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (sp12)))
private theorem fact42 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic81 _ _ fact41 («conditional_rule.closed-extension-anticompact» (X := (sp12)))
private theorem fact43 : FrechetUrysohnSpace (sp9) :=
  propLogic82 _ _ fact29 («conditional_rule.closed-extension-frechet-urysohn» (X := (sp12)))
private theorem fact44 : FirstCountableTopology (sp9) :=
  propLogic26 _ _ fact28 («conditional_rule.closed-extension-first-countable» (X := (sp12)))
private theorem fact45 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic82 _ _ fact40 («conditional_rule.closed-extension-has-nontrivial-convergent-sequence» (X := (sp12)))
private theorem fact46 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic48 _ _ fact45 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (sp9)))
private theorem fact47 : ¬(T1Space (sp3)) :=
  propLogic40 _ _ _ Shared03.fact252 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact48 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic40 _ _ _ Shared03.fact256 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact49 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic40 _ _ _ Shared03.fact242 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact50 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic40 _ _ _ Shared03.fact244 («conditional_rule.sum-kc-square» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact51 : ¬(T2Space (sp3)) :=
  propLogic40 _ _ _ Shared03.fact254 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty TopologyByExample.OmegaOne := by
  have h109 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition53 : Nonempty (OnePoint TopologyByExample.OmegaOne) := by
  have h111 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  exact h111
private theorem fact54 : ¬(CompactSpace (sp10)) :=
  have _h110 : Nonempty TopologyByExample.OmegaOne := condition52
  have _h112 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition53
  propLogic30 _ _ _ Shared02.fact92 («conditional_rule.product-compact» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact55 : ¬(CompactSpace (sp3)) :=
  propLogic39 _ _ _ fact54 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact56 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic21 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact57 : CountablyCompactSpace (sp10) :=
  propLogic86 _ _ _ _ _ Shared02.fact96 fact56 («conditional_rule.product-countably-compact-compact-factor» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact58 : CountablyCompactSpace (sp3) :=
  propLogic38 _ _ _ Shared03.fact236 fact57 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact59 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  have _h123 : Nonempty TopologyByExample.OmegaOne := condition52
  have _h124 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition53
  propLogic30 _ _ _ Shared02.fact91 («conditional_rule.product-anticompact» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact60 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic39 _ _ _ fact59 («conditional_rule.sum-anticompact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact61 : TopologyByExample.SoberSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic24 _ _ _ _ _ _ _ _ _ _ Shared02.fact84 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OmegaOne)))
private theorem fact62 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ Shared02.fact101 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact63 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic22 _ _ _ _ Shared02.fact98 fact62 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact64 : LocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic9 _ _ _ fact61 fact63 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact65 : LocallyCompactSpace (sp10) :=
  propLogic32 _ _ _ Shared02.fact101 fact64 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact66 : LocallyCompactSpace (sp3) :=
  propLogic38 _ _ _ Shared03.fact246 fact65 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic40 _ _ _ Shared03.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact68 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
private theorem fact69 : ¬(SequentialSpace (sp10)) :=
  have _h143 : Nonempty TopologyByExample.OmegaOne := condition52
  have _h144 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition53
  propLogic33 _ _ _ fact68 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact70 : ¬(SequentialSpace (sp3)) :=
  propLogic39 _ _ _ fact69 («conditional_rule.sum-sequential» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact71 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp10)))
private theorem fact72 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic39 _ _ _ fact71 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact73 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OmegaOne.bddAbove_of_countable
private theorem fact74 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.OmegaOne)))
private theorem fact75 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic23 _ _ _ Shared02.fact85 fact74 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact76 : ¬(FirstCountableTopology (sp10)) :=
  have _h157 : Nonempty TopologyByExample.OmegaOne := condition52
  propLogic31 _ _ fact75 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact77 : ¬(FirstCountableTopology (sp3)) :=
  propLogic39 _ _ _ fact76 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact78 : TopologyByExample.HasNontrivialConvergentSequence (sp10) :=
  have _h163 : Nonempty TopologyByExample.OmegaOne := condition52
  have _h164 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition53
  propLogic87 _ _ _ Shared02.fact97 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact79 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic48 _ _ fact78 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (sp10)))
private theorem fact80 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic39 _ _ _ fact79 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact81 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h171 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h170 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic60 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) fact81 fact75 h171
  exact h170
private theorem fact83 : ¬(TopologyByExample.CountablyTightSpace (sp10)) :=
  have _h172 : Nonempty TopologyByExample.OmegaOne := condition52
  have _h173 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition53
  propLogic33 _ _ _ fact82 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact84 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic39 _ _ _ fact83 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp10)))
private theorem fact85 : ¬(T1Space (sp0)) :=
  propLogic40 _ _ _ Shared03.fact86 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact86 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic40 _ _ _ Shared03.fact89 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact87 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic40 _ _ _ Shared03.fact68 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact88 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic40 _ _ _ Shared03.fact73 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact89 : ¬(T2Space (sp0)) :=
  propLogic40 _ _ _ Shared03.fact87 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact90 : ¬(CompactSpace (sp0)) :=
  propLogic39 _ _ _ fact54 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact91 : CountablyCompactSpace (sp0) :=
  propLogic38 _ _ _ Shared03.fact54 fact57 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact92 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic40 _ _ _ Shared03.fact37 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact93 : LocallyCompactSpace (sp0) :=
  propLogic38 _ _ _ Shared03.fact77 fact65 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact94 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic78 _ _ _ Shared02.fact84 Shared02.fact100 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact95 : T2Space (sp10) :=
  propLogic32 _ _ _ Shared02.fact84 fact94 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact96 : TopologyByExample.KCSpace (sp10) :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp10)))
private theorem fact97 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp10)))
private theorem fact98 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic38 _ _ _ Shared03.fact38 fact97 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact99 : ¬(SequentialSpace (sp0)) :=
  propLogic39 _ _ _ fact69 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact100 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic39 _ _ _ fact71 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact101 : ¬(FirstCountableTopology (sp0)) :=
  propLogic39 _ _ _ fact76 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact102 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic40 _ _ _ Shared03.fact83 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact103 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic39 _ _ _ fact83 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp10)))
private theorem fact104 : ¬(T1Space (sp2)) :=
  propLogic40 _ _ _ Shared03.fact86 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact105 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic40 _ _ _ Shared03.fact89 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact106 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic40 _ _ _ Shared03.fact68 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact107 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic40 _ _ _ Shared03.fact73 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact108 : ¬(T2Space (sp2)) :=
  propLogic40 _ _ _ Shared03.fact87 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact109 : CompactSpace (sp2) :=
  propLogic38 _ _ _ Shared03.fact41 Shared03.fact189 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact110 : CountablyCompactSpace (sp2) :=
  propLogic38 _ _ _ Shared03.fact54 Shared03.fact195 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact111 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic40 _ _ _ Shared03.fact37 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact112 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic39 _ _ _ Shared03.fact208 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact113 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic38 _ _ _ Shared03.fact38 Shared03.fact188 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact114 : ¬(SequentialSpace (sp2)) :=
  propLogic39 _ _ _ Shared03.fact211 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact115 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic39 _ _ _ Shared03.fact201 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact116 : ¬(FirstCountableTopology (sp2)) :=
  propLogic39 _ _ _ Shared03.fact200 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact117 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic40 _ _ _ Shared03.fact83 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact118 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic38 _ _ _ Shared03.fact51 Shared03.fact194 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp11)))
private theorem fact119 : T1Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic26 _ _ Shared02.fact85 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact120 : T1Space (sp10) :=
  propLogic32 _ _ _ Shared02.fact85 fact119 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact121 : T1Space (sp4) :=
  propLogic38 _ _ _ Shared02.fact216 fact120 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact122 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic40 _ _ _ Shared02.fact218 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact123 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic40 _ _ _ Shared02.fact208 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact124 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic40 _ _ _ Shared02.fact209 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact125 : ¬(T2Space (sp4)) :=
  propLogic40 _ _ _ Shared02.fact217 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact126 : ¬(CompactSpace (sp4)) :=
  propLogic39 _ _ _ fact54 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact127 : CountablyCompactSpace (sp4) :=
  propLogic38 _ _ _ Shared02.fact205 fact57 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact128 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic39 _ _ _ fact59 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact129 : LocallyCompactSpace (sp4) :=
  propLogic38 _ _ _ Shared02.fact210 fact65 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact130 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic40 _ _ _ Shared02.fact198 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact131 : ¬(SequentialSpace (sp4)) :=
  propLogic39 _ _ _ fact69 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact132 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic39 _ _ _ fact71 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact133 : ¬(FirstCountableTopology (sp4)) :=
  propLogic39 _ _ _ fact76 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact134 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic39 _ _ _ fact79 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact135 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic39 _ _ _ fact83 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (sp10)))
private theorem fact136 : T1Space (sp5) :=
  propLogic67 _ _ _ Shared02.fact193 fact120 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact137 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic66 _ _ _ Shared02.fact196 («conditional_rule.sum-unique-sequential-limits» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact138 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic66 _ _ _ Shared02.fact177 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact139 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic66 _ _ _ Shared02.fact180 («conditional_rule.sum-kc-square» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact140 : ¬(T2Space (sp5)) :=
  propLogic66 _ _ _ Shared02.fact179 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact141 : ¬(CompactSpace (sp5)) :=
  propLogic65 _ _ _ fact54 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact142 : CountablyCompactSpace (sp5) :=
  propLogic67 _ _ _ Shared02.fact171 fact57 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact143 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact33 («conditional_rule.sum-anticompact» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact144 : LocallyCompactSpace (sp5) :=
  propLogic67 _ _ _ Shared02.fact188 fact65 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact145 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic67 _ _ _ Shared02.fact156 fact97 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact146 : ¬(SequentialSpace (sp5)) :=
  propLogic65 _ _ _ fact69 («conditional_rule.sum-sequential» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact147 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic65 _ _ _ fact71 («conditional_rule.sum-frechet-urysohn» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact148 : ¬(FirstCountableTopology (sp5)) :=
  propLogic65 _ _ _ fact76 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact149 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic66 _ _ _ Shared01.fact49 («conditional_rule.sum-sequentially-discrete» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact150 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic65 _ _ _ fact83 («conditional_rule.sum-countable-tightness» (X := (CofiniteTopology ℕ)) (Y := (sp10)))
private theorem fact151 : T1Space (sp6) :=
  propLogic38 _ _ _ Shared00.fact119 Shared03.fact185 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact152 : TopologyByExample.UniqueSequentialLimitsSpace (sp6) :=
  propLogic38 _ _ _ Shared00.fact120 Shared03.fact216 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact153 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic39 _ _ _ Shared03.fact186 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact154 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic39 _ _ _ Shared03.fact202 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact155 : ¬(T2Space (sp6)) :=
  propLogic39 _ _ _ Shared03.fact214 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact156 : CompactSpace (sp6) :=
  propLogic38 _ _ _ Shared00.fact95 Shared03.fact189 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact157 : CountablyCompactSpace (sp6) :=
  propLogic38 _ _ _ Shared00.fact105 Shared03.fact195 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact158 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic40 _ _ _ Shared00.fact93 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact159 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic39 _ _ _ Shared03.fact208 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact160 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic38 _ _ _ Shared00.fact94 Shared03.fact188 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact161 : ¬(SequentialSpace (sp6)) :=
  propLogic40 _ _ _ Shared00.fact110 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact162 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic40 _ _ _ Shared00.fact111 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact163 : ¬(FirstCountableTopology (sp6)) :=
  propLogic40 _ _ _ Shared00.fact109 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact164 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic40 _ _ _ Shared00.fact118 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact165 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic40 _ _ _ Shared00.fact104 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (sp11)))
private theorem fact166 : T1Space (sp12) :=
  propLogic84 _ _ Shared02.fact85 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact167 : T1Space (sp7) :=
  propLogic38 _ _ _ fact166 Shared03.fact112 («conditional_rule.sum-t1» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact168 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ Shared02.fact98 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OmegaOne)))
private theorem fact169 : TopologyByExample.UniqueSequentialLimitsSpace (sp12) :=
  propLogic84 _ _ fact168 («conditional_rule.countable-power-unique-sequential-limits» (X := (TopologyByExample.OmegaOne)))
private theorem fact170 : TopologyByExample.UniqueSequentialLimitsSpace (sp7) :=
  propLogic38 _ _ _ fact169 Shared03.fact113 («conditional_rule.sum-unique-sequential-limits» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact171 : TopologyByExample.KCSpace (sp7) :=
  propLogic38 _ _ _ fact24 Shared03.fact96 («conditional_rule.sum-kc-space» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact172 : TopologyByExample.KCSquare (sp12) :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (sp12)))
private theorem fact173 : TopologyByExample.KCSquare (sp7) :=
  propLogic38 _ _ _ fact172 Shared03.fact105 («conditional_rule.sum-kc-square» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact174 : T2Space (sp7) :=
  propLogic38 _ _ _ fact23 Shared03.fact95 («conditional_rule.sum-t2» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact175 : ¬(CompactSpace (sp7)) :=
  propLogic40 _ _ _ fact11 («conditional_rule.sum-compact» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact176 : CountablyCompactSpace (sp7) :=
  propLogic38 _ _ _ fact16 Shared03.fact100 («conditional_rule.sum-countably-compact» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact177 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic39 _ _ _ Shared03.fact94 («conditional_rule.sum-anticompact» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact178 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic40 _ _ _ fact20 («conditional_rule.sum-locally-compact» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact179 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic38 _ _ _ fact25 Shared03.fact97 («conditional_rule.sum-coherent» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact180 : SequentialSpace (sp7) :=
  propLogic38 _ _ _ fact30 Shared03.fact98 («conditional_rule.sum-sequential» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact181 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic39 _ _ _ Shared03.fact103 («conditional_rule.sum-frechet-urysohn» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact182 : ¬(FirstCountableTopology (sp7)) :=
  propLogic39 _ _ _ Shared03.fact104 («conditional_rule.sum-first-countable» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact183 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic39 _ _ _ Shared03.fact111 («conditional_rule.sum-sequentially-discrete» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact184 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic38 _ _ _ fact36 Shared03.fact99 («conditional_rule.sum-countable-tightness» (X := (sp12)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact185 : T1Space (sp8) :=
  propLogic67 _ _ _ Shared02.fact81 fact166 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact186 : TopologyByExample.UniqueSequentialLimitsSpace (sp8) :=
  propLogic67 _ _ _ Shared02.fact82 fact169 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact187 : TopologyByExample.KCSpace (sp8) :=
  propLogic67 _ _ _ Shared02.fact64 fact24 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact188 : TopologyByExample.KCSquare (sp8) :=
  propLogic67 _ _ _ Shared02.fact76 fact172 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact189 : T2Space (sp8) :=
  propLogic67 _ _ _ Shared02.fact63 fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact190 : ¬(CompactSpace (sp8)) :=
  propLogic65 _ _ _ fact11 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact191 : CountablyCompactSpace (sp8) :=
  propLogic67 _ _ _ Shared02.fact72 fact16 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact192 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic66 _ _ _ Shared02.fact62 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact193 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic65 _ _ _ fact20 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact194 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic67 _ _ _ Shared02.fact65 fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact195 : SequentialSpace (sp8) :=
  propLogic67 _ _ _ Shared02.fact70 fact30 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact196 : FrechetUrysohnSpace (sp8) :=
  propLogic67 _ _ _ Shared02.fact69 fact29 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact197 : ¬(FirstCountableTopology (sp8)) :=
  propLogic66 _ _ _ Shared02.fact75 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact198 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic66 _ _ _ Shared02.fact80 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact199 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic67 _ _ _ Shared02.fact71 fact36 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp12)))
private theorem fact200 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp12)) :=
  propLogic48 _ _ fact40 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (sp12)))
private theorem fact201 : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic27 _ _ Shared02.fact98 («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (TopologyByExample.OmegaOne)))
private theorem fact202 : TopologyByExample.UniqueSequentialLimitsSpace (sp10) :=
  propLogic32 _ _ _ fact168 fact201 (fun _ _ ↦ «conditional_rule.product-unique-sequential-limits.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact203 : TopologyByExample.KCSquare (sp10) :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (sp10)))
-- 000000100110001: sum(franklin-compact, omega-one-power-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) := ⟨fact2, fact4, fact6, fact8, fact10, fact13, fact18, fact19, fact22, fact27, fact32, fact33, fact34, fact35, fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) = (fun i ↦ (17984 : Nat).testBit i.val) :=
  Core.mk_realises 17984 (dec_false fact2) (dec_false fact4) (dec_false fact6) (dec_false fact8) (dec_false fact10) (dec_false fact13) (dec_true fact18) (dec_false fact19) (dec_false fact22) (dec_true fact27) (dec_true fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17984 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))), inferInstance, realises30⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))), inferInstance, ?_⟩
    exact Core.mk_realises 17984 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact27)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact38))
-- 000000100111101: omega-one-power-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(T1Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) ∧ (SequentialSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) := ⟨fact1, fact3, fact5, fact7, fact9, fact12, fact17, fact42, fact21, fact26, fact31, fact43, fact44, fact46, fact37⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) = (fun i ↦ (24128 : Nat).testBit i.val) :=
  Core.mk_realises 24128 (dec_false fact1) (dec_false fact3) (dec_false fact5) (dec_false fact7) (dec_false fact9) (dec_false fact12) (dec_true fact17) (dec_false fact42) (dec_false fact21) (dec_true fact26) (dec_true fact31) (dec_true fact43) (dec_true fact44) (dec_false fact46) (dec_true fact37)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24128 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)), inferInstance, realises32⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 24128 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact26)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact31)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact37))
-- 000000101000000: sum(poset-two-zeros, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨fact47, fact48, fact49, fact50, fact51, fact55, fact58, fact60, fact66, fact67, fact70, fact72, fact77, fact80, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (320 : Nat).testBit i.val) :=
  Core.mk_realises 320 (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact55) (dec_true fact58) (dec_false fact60) (dec_true fact66) (dec_false fact67) (dec_false fact70) (dec_false fact72) (dec_false fact77) (dec_false fact80) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (320 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises33⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 320 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact84))
-- 000000101100000: sum(either-or, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact98, fact99, fact100, fact101, fact102, fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (832 : Nat).testBit i.val) :=
  Core.mk_realises 832 (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact91) (dec_false fact92) (dec_true fact93) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (832 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises38⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 832 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact90)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact93)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact103))
-- 000001100100001: sum(either-or, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (16992 : Nat).testBit i.val) :=
  Core.mk_realises 16992 (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_true fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_true fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_true fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16992 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, realises51⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, ?_⟩
    exact Core.mk_realises 16992 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact108)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact109)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact118))
-- 100000101000000: sum(telophase, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (321 : Nat).testBit i.val) :=
  Core.mk_realises 321 (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_true fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (321 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises96⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 321 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact126)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact128)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact135))
-- 100000101100000: sum(cofinite-naturals, omega-one-times-successor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))) := ⟨fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (833 : Nat).testBit i.val) :=
  Core.mk_realises 833 (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_true fact144) (dec_true fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (833 : Nat).testBit i.val) := by
  first
  | exact ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, realises101⟩
  | let smallEquiv := (equivShrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 833 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact141)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact143)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact144)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact147)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact148)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact150))
-- 110001100100000: sum(long-circle, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (611 : Nat).testBit i.val) :=
  Core.mk_realises 611 (dec_true fact151) (dec_true fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (611 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, realises149⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, ?_⟩
    exact Core.mk_realises 611 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact151)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact153)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact154)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact155)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact156)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact159)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact160)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact161)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact162)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact163)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact164)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact165))
-- 110001100100001: opc-arens-fort
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (T1Space (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSquare (OnePoint TopologyByExample.ArensFort))) ∧ (¬(T2Space (OnePoint TopologyByExample.ArensFort))) ∧ (CompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (CountablyCompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.ArensFort)) := ⟨Shared03.fact185, Shared03.fact216, Shared03.fact186, Shared03.fact202, Shared03.fact214, Shared03.fact189, Shared03.fact195, Shared03.fact187, Shared03.fact208, Shared03.fact188, Shared03.fact211, Shared03.fact201, Shared03.fact200, Shared03.fact213, Shared03.fact194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (OnePoint TopologyByExample.ArensFort) = (fun i ↦ (16995 : Nat).testBit i.val) :=
  Core.mk_realises 16995 (dec_true Shared03.fact185) (dec_true Shared03.fact216) (dec_false Shared03.fact186) (dec_false Shared03.fact202) (dec_false Shared03.fact214) (dec_true Shared03.fact189) (dec_true Shared03.fact195) (dec_false Shared03.fact187) (dec_false Shared03.fact208) (dec_true Shared03.fact188) (dec_false Shared03.fact211) (dec_false Shared03.fact201) (dec_false Shared03.fact200) (dec_false Shared03.fact213) (dec_true Shared03.fact194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16995 : Nat).testBit i.val) := by
  first
  | exact ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, realises150⟩
  | let smallEquiv := (equivShrink.{0} (OnePoint TopologyByExample.ArensFort)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (OnePoint TopologyByExample.ArensFort), inferInstance, ?_⟩
    exact Core.mk_realises 16995 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared03.fact185)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared03.fact216)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact186)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared03.fact202)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared03.fact214)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact189)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact195)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact187)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact208)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared03.fact188)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact211)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact201)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared03.fact200)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact213)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact194))
-- 111110100110001: sum(omega-one-power, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness202 : (T1Space ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.KCSquare ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (T2Space ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CountablyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CoherentSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact167, fact170, fact171, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises202 : Core.studyRow ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18015 : Nat).testBit i.val) :=
  Core.mk_realises 18015 (dec_true fact167) (dec_true fact170) (dec_true fact171) (dec_true fact173) (dec_true fact174) (dec_false fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_true fact179) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_true fact184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18015 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises202⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18015 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact167)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact170)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact171)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact173)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact174)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact175)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact176)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact177)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact178)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact179)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact180)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact181)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact182)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact183)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact184))
-- 111110100111001: sum(fort-two-to-c, omega-one-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness203 : (T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))) := ⟨fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises203 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)) = (fun i ↦ (20063 : Nat).testBit i.val) :=
  Core.mk_realises 20063 (dec_true fact185) (dec_true fact186) (dec_true fact187) (dec_true fact188) (dec_true fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_true fact195) (dec_true fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20063 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)), inferInstance, realises203⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (ℕ → TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 20063 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact185)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact186)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact187)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact188)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact189)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact190)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact191)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact192)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact193)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact194)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact195)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact196)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact197)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact198)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact199))
-- 111110100111101: omega-one-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness204 : (T1Space (ℕ → TopologyByExample.OmegaOne)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSquare (ℕ → TopologyByExample.OmegaOne)) ∧ (T2Space (ℕ → TopologyByExample.OmegaOne)) ∧ (¬(CompactSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.AnticompactSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (SequentialSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (FrechetUrysohnSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (FirstCountableTopology (ℕ → TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.OmegaOne)) := ⟨fact166, fact169, fact24, fact172, fact23, fact11, fact16, fact41, fact20, fact25, fact30, fact29, fact28, fact200, fact36⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises204 : Core.studyRow (ℕ → TopologyByExample.OmegaOne) = (fun i ↦ (24159 : Nat).testBit i.val) :=
  Core.mk_realises 24159 (dec_true fact166) (dec_true fact169) (dec_true fact24) (dec_true fact172) (dec_true fact23) (dec_false fact11) (dec_true fact16) (dec_false fact41) (dec_false fact20) (dec_true fact25) (dec_true fact30) (dec_true fact29) (dec_true fact28) (dec_false fact200) (dec_true fact36)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24159 : Nat).testBit i.val) := by
  first
  | exact ⟨(ℕ → TopologyByExample.OmegaOne), inferInstance, realises204⟩
  | let smallEquiv := (equivShrink.{0} (ℕ → TopologyByExample.OmegaOne)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (ℕ → TopologyByExample.OmegaOne), inferInstance, ?_⟩
    exact Core.mk_realises 24159 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact166)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact169)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact172)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact25)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact30)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact29)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact200)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact36))
-- 111110101100000: omega-one-times-successor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (T1Space (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSquare (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (T2Space (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (¬(CompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (CountablyCompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) ∧ (¬(SequentialSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(FirstCountableTopology (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne))) := ⟨fact120, fact202, fact96, fact203, fact95, fact54, fact57, fact59, fact65, fact97, fact69, fact71, fact76, fact79, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) = (fun i ↦ (863 : Nat).testBit i.val) :=
  Core.mk_realises 863 (dec_true fact120) (dec_true fact202) (dec_true fact96) (dec_true fact203) (dec_true fact95) (dec_false fact54) (dec_true fact57) (dec_false fact59) (dec_true fact65) (dec_true fact97) (dec_false fact69) (dec_false fact71) (dec_false fact76) (dec_false fact79) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (863 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne), inferInstance, realises205⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne), inferInstance, ?_⟩
    exact Core.mk_realises 863 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact120)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact202)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact96)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact203)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact83))
end TopologyByExample.Slices.WeakSeparation.Witnesses
