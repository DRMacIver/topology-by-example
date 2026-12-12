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
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CollapsedSpine
public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PuncturedFedorchuk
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
Generated witness proof shard 00 for explicit study spaces.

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
private noncomputable abbrev sp1 := (TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev sp2 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev sp3 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp4 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev sp5 := (TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)
private noncomputable abbrev sp6 := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)
private noncomputable abbrev sp7 := (TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev sp8 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)
private noncomputable abbrev sp9 := (TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)
private theorem fact0 : ¬(T1Space (sp3)) :=
  propLogic56 _ _ _ Shared03.fact163 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic56 _ _ _ Shared03.fact165 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic56 _ _ _ Shared03.fact154 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic56 _ _ _ Shared03.fact155 («conditional_rule.sum-kc-square» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact4 : ¬(T2Space (sp3)) :=
  propLogic56 _ _ _ Shared03.fact164 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact5 : ZeroDimensionalSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instZeroDimensionalSpace
private theorem fact6 : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.scatteredSpace
private theorem fact7 : T0Space TopologyByExample.ArensSpace :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensSpace)))
private theorem fact8 : TotallySeparatedSpace TopologyByExample.ArensSpace :=
  propLogic17 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSpace)))
private theorem fact9 : T2Space TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact8 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ArensSpace)))
private theorem fact10 : Countable TopologyByExample.ArensSpace := inferInstance
private theorem fact11 : SequentialSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instSequentialSpace
private theorem fact12 : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact11 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ArensSpace)))
private theorem fact13 : ¬(FrechetUrysohnSpace TopologyByExample.ArensSpace) := TopologyByExample.ArensSpace.not_frechetUrysohnSpace
private theorem fact14 : ¬(FirstCountableTopology TopologyByExample.ArensSpace) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : ¬(∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) := by
  have h24 : (∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) → (FirstCountableTopology TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ArensSpace)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ArensSpace)
  have h19 : ¬(∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) := propLogic45 (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) (FirstCountableTopology TopologyByExample.ArensSpace) (∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) fact12 fact14 h24
  exact h19
private theorem fact16 : ¬(CompactSpace TopologyByExample.ArensSpace) :=
  propLogic70 _ _ _ _ fact9 fact10 fact15 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ArensSpace)))
private theorem fact17 : ¬(CompactSpace (sp3)) :=
  propLogic57 _ _ _ fact16 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact18 : CompletelyRegularSpace TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.ArensSpace)))
private theorem fact19 : RegularSpace TopologyByExample.ArensSpace :=
  propLogic3 _ _ fact18 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ArensSpace)))
private theorem fact20 : HereditarilyLindelofSpace TopologyByExample.ArensSpace :=
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ArensSpace)))
private theorem fact21 : PerfectlyNormalSpace TopologyByExample.ArensSpace :=
  propLogic17 _ _ _ fact19 fact20 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.ArensSpace)))
private theorem fact22 : ¬(CountablyCompactSpace TopologyByExample.ArensSpace) :=
  propLogic37 _ _ _ fact21 fact14 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact23 : ¬(CountablyCompactSpace (sp3)) :=
  propLogic57 _ _ _ fact22 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact24 : ¬(AlexandrovDiscrete TopologyByExample.ArensSpace) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact25 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ArensSpace :=
  propLogic71 _ _ _ fact11 fact24 (fun _ h2 ↦ «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.ArensSpace)) (h2 := h2))
private theorem fact26 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.ArensSpace) :=
  propLogic9 _ _ fact25 (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (TopologyByExample.ArensSpace)))
private theorem fact27 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic57 _ _ _ fact26 («conditional_rule.sum-anticompact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact28 : ¬(SecondCountableTopology TopologyByExample.ArensSpace) :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact29 : ¬(LocallyCompactSpace TopologyByExample.ArensSpace) :=
  propLogic72 _ _ _ _ fact10 fact9 fact28 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
private theorem fact30 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic57 _ _ _ fact29 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact31 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic56 _ _ _ Shared03.fact143 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact32 : SequentialSpace (sp3) :=
  propLogic58 _ _ _ fact11 Shared03.fact160 («conditional_rule.sum-sequential» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact33 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic57 _ _ _ fact13 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact34 : ¬(FirstCountableTopology (sp3)) :=
  propLogic57 _ _ _ fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact35 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ArensSpace) := TopologyByExample.ArensSpace.not_sequentiallyDiscreteSpace
private theorem fact36 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic57 _ _ _ fact35 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact37 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic58 _ _ _ fact12 Shared03.fact149 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact38 : ¬(T1Space (sp2)) :=
  propLogic43 _ _ _ Shared03.fact186 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact39 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic43 _ _ _ Shared02.fact104 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact40 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic43 _ _ _ Shared02.fact87 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact41 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic43 _ _ _ Shared02.fact91 («conditional_rule.sum-kc-square» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact42 : ¬(T2Space (sp2)) :=
  propLogic43 _ _ _ Shared02.fact103 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact43 : ¬(CompactSpace (sp2)) :=
  propLogic55 _ _ _ Shared02.fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact44 : ¬(CountablyCompactSpace (sp2)) :=
  propLogic55 _ _ _ Shared02.fact13 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact45 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic43 _ _ _ Shared02.fact59 («conditional_rule.sum-anticompact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact46 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic55 _ _ _ Shared02.fact18 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact47 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic41 _ _ _ Shared02.fact60 Shared02.fact1 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact48 : ¬(SequentialSpace (sp2)) :=
  propLogic55 _ _ _ Shared02.fact19 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact49 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic55 _ _ _ Shared02.fact15 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact50 : ¬(FirstCountableTopology (sp2)) :=
  propLogic55 _ _ _ Shared02.fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact51 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic43 _ _ _ Shared02.fact101 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact52 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic41 _ _ _ Shared03.fact174 Shared02.fact11 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.Appert)))
private theorem fact53 : ¬(T1Space (sp8)) :=
  propLogic43 _ _ _ Shared00.fact132 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact54 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic43 _ _ _ Shared00.fact138 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact55 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic43 _ _ _ Shared00.fact110 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact56 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic43 _ _ _ Shared00.fact111 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact57 : ¬(T2Space (sp8)) :=
  propLogic43 _ _ _ Shared00.fact137 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact58 : ¬(CompactSpace (sp8)) :=
  propLogic55 _ _ _ fact16 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact59 : ¬(CountablyCompactSpace (sp8)) :=
  propLogic55 _ _ _ fact22 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact60 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic55 _ _ _ fact26 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact61 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic55 _ _ _ fact29 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact62 : TopologyByExample.KCSpace TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact9 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensSpace)))
private theorem fact63 : TopologyByExample.CoherentSpace TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ArensSpace)))
private theorem fact64 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic41 _ _ _ Shared00.fact89 fact63 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact65 : SequentialSpace (sp8) :=
  propLogic41 _ _ _ Shared00.fact126 fact11 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact66 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic55 _ _ _ fact13 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact67 : ¬(FirstCountableTopology (sp8)) :=
  propLogic55 _ _ _ fact14 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact68 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic55 _ _ _ fact35 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact69 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic41 _ _ _ Shared00.fact95 fact12 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact70 : T1Space (sp9) :=
  propLogic41 _ _ _ Shared03.fact122 Shared02.fact4 («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact71 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp9)) :=
  propLogic43 _ _ _ Shared03.fact124 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact72 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic43 _ _ _ Shared03.fact118 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact73 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic43 _ _ _ Shared03.fact119 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact74 : ¬(T2Space (sp9)) :=
  propLogic43 _ _ _ Shared03.fact123 («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact75 : ¬(CompactSpace (sp9)) :=
  propLogic55 _ _ _ Shared02.fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact76 : ¬(CountablyCompactSpace (sp9)) :=
  propLogic55 _ _ _ Shared02.fact13 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact77 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic43 _ _ _ Shared03.fact107 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact78 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic55 _ _ _ Shared02.fact18 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact79 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic43 _ _ _ Shared03.fact106 («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact80 : ¬(SequentialSpace (sp9)) :=
  propLogic55 _ _ _ Shared02.fact19 («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact81 : ¬(FrechetUrysohnSpace (sp9)) :=
  propLogic55 _ _ _ Shared02.fact15 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact82 : ¬(FirstCountableTopology (sp9)) :=
  propLogic55 _ _ _ Shared02.fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact83 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic43 _ _ _ Shared03.fact121 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact84 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic41 _ _ _ Shared03.fact111 Shared02.fact11 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.Appert)))
private theorem fact85 : T1Space TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact9 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSpace)))
private theorem fact86 : T1Space (sp6) :=
  propLogic41 _ _ _ Shared03.fact122 fact85 («conditional_rule.sum-t1» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact87 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact124 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact88 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact118 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact89 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic43 _ _ _ Shared03.fact119 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact90 : ¬(T2Space (sp6)) :=
  propLogic43 _ _ _ Shared03.fact123 («conditional_rule.sum-t2» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact91 : ¬(CompactSpace (sp6)) :=
  propLogic55 _ _ _ fact16 («conditional_rule.sum-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact92 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic55 _ _ _ fact22 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact93 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic55 _ _ _ fact26 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact94 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic55 _ _ _ fact29 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact95 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic43 _ _ _ Shared03.fact106 («conditional_rule.sum-coherent» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact96 : SequentialSpace (sp6) :=
  propLogic41 _ _ _ Shared03.fact120 fact11 («conditional_rule.sum-sequential» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact97 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic55 _ _ _ fact13 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact98 : ¬(FirstCountableTopology (sp6)) :=
  propLogic55 _ _ _ fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact99 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic55 _ _ _ fact35 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact100 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic41 _ _ _ Shared03.fact111 fact12 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MultiFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact101 : T1Space (sp7) :=
  propLogic58 _ _ _ Shared02.fact4 Shared03.fact20 («conditional_rule.sum-t1» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact102 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact21 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact103 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact22 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact104 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic56 _ _ _ Shared03.fact32 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact105 : ¬(T2Space (sp7)) :=
  propLogic56 _ _ _ Shared03.fact36 («conditional_rule.sum-t2» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact106 : ¬(CompactSpace (sp7)) :=
  propLogic57 _ _ _ Shared02.fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact107 : ¬(CountablyCompactSpace (sp7)) :=
  propLogic57 _ _ _ Shared02.fact13 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact108 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact23 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact109 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic57 _ _ _ Shared02.fact18 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact110 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic58 _ _ _ Shared02.fact1 Shared03.fact24 («conditional_rule.sum-coherent» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact111 : ¬(SequentialSpace (sp7)) :=
  propLogic57 _ _ _ Shared02.fact19 («conditional_rule.sum-sequential» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact112 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic57 _ _ _ Shared02.fact15 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact113 : ¬(FirstCountableTopology (sp7)) :=
  propLogic57 _ _ _ Shared02.fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact114 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact35 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact115 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic58 _ _ _ Shared02.fact11 Shared03.fact28 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact116 : T1Space (sp4) :=
  propLogic58 _ _ _ fact85 Shared03.fact20 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact117 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic56 _ _ _ Shared03.fact21 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact118 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic56 _ _ _ Shared03.fact22 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact119 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic56 _ _ _ Shared03.fact32 («conditional_rule.sum-kc-square» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact120 : ¬(T2Space (sp4)) :=
  propLogic56 _ _ _ Shared03.fact36 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact121 : ¬(CompactSpace (sp4)) :=
  propLogic57 _ _ _ fact16 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact122 : ¬(CountablyCompactSpace (sp4)) :=
  propLogic57 _ _ _ fact22 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact123 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic57 _ _ _ fact26 («conditional_rule.sum-anticompact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact124 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic57 _ _ _ fact29 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact125 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic58 _ _ _ fact63 Shared03.fact24 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact126 : SequentialSpace (sp4) :=
  propLogic58 _ _ _ fact11 Shared03.fact34 («conditional_rule.sum-sequential» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact127 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic57 _ _ _ fact13 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact128 : ¬(FirstCountableTopology (sp4)) :=
  propLogic57 _ _ _ fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact129 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic57 _ _ _ fact35 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact130 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic58 _ _ _ fact12 Shared03.fact28 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact131 : T1Space (sp1) :=
  propLogic41 _ _ _ Shared01.fact34 Shared02.fact23 («conditional_rule.sum-t1» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact132 : TopologyByExample.UniqueSequentialLimitsSpace (sp1) :=
  propLogic41 _ _ _ Shared01.fact43 Shared02.fact30 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact133 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic55 _ _ _ Shared02.fact24 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact134 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic55 _ _ _ Shared02.fact35 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact135 : ¬(T2Space (sp1)) :=
  propLogic55 _ _ _ Shared02.fact31 («conditional_rule.sum-t2» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact136 : CompactSpace (sp1) :=
  propLogic41 _ _ _ Shared01.fact35 Shared02.fact27 («conditional_rule.sum-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact137 : CountablyCompactSpace (sp1) :=
  propLogic41 _ _ _ Shared01.fact42 Shared02.fact29 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact138 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic55 _ _ _ Shared02.fact25 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact139 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic43 _ _ _ Shared01.fact48 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact140 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic41 _ _ _ Shared01.fact40 Shared02.fact26 («conditional_rule.sum-coherent» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact141 : ¬(SequentialSpace (sp1)) :=
  propLogic55 _ _ _ Shared02.fact33 («conditional_rule.sum-sequential» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact142 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic55 _ _ _ Shared02.fact34 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact143 : ¬(FirstCountableTopology (sp1)) :=
  propLogic55 _ _ _ Shared02.fact32 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact144 : TopologyByExample.SequentiallyDiscreteSpace (sp1) :=
  propLogic41 _ _ _ Shared01.fact32 Shared02.fact21 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact145 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic55 _ _ _ Shared02.fact28 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CollapsedSpine.Compactification)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact146 : T1Space (sp0) :=
  propLogic58 _ _ _ fact85 Shared00.fact260 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact147 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ArensSpace :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.ArensSpace)))
private theorem fact148 : TopologyByExample.UniqueSequentialLimitsSpace (sp0) :=
  propLogic58 _ _ _ fact147 Shared00.fact261 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact149 : TopologyByExample.KCSpace (sp0) :=
  propLogic58 _ _ _ fact62 Shared00.fact250 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact150 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic56 _ _ _ Shared00.fact259 («conditional_rule.sum-kc-square» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact151 : ¬(T2Space (sp0)) :=
  propLogic56 _ _ _ Shared00.fact258 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact152 : ¬(CompactSpace (sp0)) :=
  propLogic57 _ _ _ fact16 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact153 : ¬(CountablyCompactSpace (sp0)) :=
  propLogic57 _ _ _ fact22 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact154 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic57 _ _ _ fact26 («conditional_rule.sum-anticompact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact155 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic57 _ _ _ fact29 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact156 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic58 _ _ _ fact63 Shared00.fact251 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact157 : SequentialSpace (sp0) :=
  propLogic58 _ _ _ fact11 Shared00.fact254 («conditional_rule.sum-sequential» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact158 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic57 _ _ _ fact13 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact159 : ¬(FirstCountableTopology (sp0)) :=
  propLogic57 _ _ _ fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact160 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic57 _ _ _ fact35 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact161 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic58 _ _ _ fact12 Shared00.fact255 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact162 : T1Space (sp5) :=
  propLogic41 _ _ _ Shared02.fact40 fact85 («conditional_rule.sum-t1» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact163 : TopologyByExample.UniqueSequentialLimitsSpace (sp5) :=
  propLogic41 _ _ _ Shared02.fact39 fact147 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact164 : TopologyByExample.KCSpace (sp5) :=
  propLogic41 _ _ _ Shared02.fact38 fact62 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact165 : TopologyByExample.KCSquare TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact9 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.ArensSpace)))
private theorem fact166 : TopologyByExample.KCSquare (sp5) :=
  propLogic41 _ _ _ Shared02.fact37 fact165 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact167 : ¬(T2Space (sp5)) :=
  propLogic43 _ _ _ Shared02.fact42 («conditional_rule.sum-t2» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact168 : ¬(CompactSpace (sp5)) :=
  propLogic55 _ _ _ fact16 («conditional_rule.sum-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact169 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic55 _ _ _ fact22 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact170 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic55 _ _ _ fact26 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact171 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic55 _ _ _ fact29 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact172 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic41 _ _ _ Shared02.fact47 fact63 («conditional_rule.sum-coherent» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact173 : SequentialSpace (sp5) :=
  propLogic41 _ _ _ Shared02.fact50 fact11 («conditional_rule.sum-sequential» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact174 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic55 _ _ _ fact13 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact175 : ¬(FirstCountableTopology (sp5)) :=
  propLogic55 _ _ _ fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact176 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic55 _ _ _ fact35 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact177 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic41 _ _ _ Shared02.fact51 fact12 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.ArensSpace)))
private theorem fact178 : TopologyByExample.KCSquare TopologyByExample.Appert :=
  propLogic6 _ _ Shared02.fact3 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.Appert)))
-- 000000000010001: sum(arens-space, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact0, fact1, fact2, fact3, fact4, fact17, fact23, fact27, fact30, fact31, fact32, fact33, fact34, fact36, fact37⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (17408 : Nat).testBit i.val) :=
  Core.mk_realises 17408 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact17) (dec_false fact23) (dec_false fact27) (dec_false fact30) (dec_false fact31) (dec_true fact32) (dec_false fact33) (dec_false fact34) (dec_false fact36) (dec_true fact37)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17408 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises2⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 17408 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact37))
-- 000000000100001: sum(either-or, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert))) ∧ (¬(SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert))) := ⟨fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (16896 : Nat).testBit i.val) :=
  Core.mk_realises 16896 (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_true fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_true fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16896 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)), inferInstance, realises6⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.Appert)), inferInstance, ?_⟩
    exact Core.mk_realises 16896 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact51)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact52))
-- 000000000110001: sum(odd-even, arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace))) := ⟨fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact64, fact65, fact66, fact67, fact68, fact69⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)) = (fun i ↦ (17920 : Nat).testBit i.val) :=
  Core.mk_realises 17920 (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact64) (dec_true fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact69)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17920 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)), inferInstance, realises7⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.ArensSpace)), inferInstance, ?_⟩
    exact Core.mk_realises 17920 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact64)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact69))
-- 100000000000001: sum(multi-fan, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert))) := ⟨fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (16385 : Nat).testBit i.val) :=
  Core.mk_realises 16385 (dec_true fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_true fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16385 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)), inferInstance, realises67⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.Appert)), inferInstance, ?_⟩
    exact Core.mk_realises 16385 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact84))
-- 100000000010001: sum(multi-fan, arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (T1Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(T2Space ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (SequentialSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace))) := ⟨fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)) = (fun i ↦ (17409 : Nat).testBit i.val) :=
  Core.mk_realises 17409 (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_true fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17409 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)), inferInstance, realises68⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MultiFan) ⊕ (TopologyByExample.ArensSpace)), inferInstance, ?_⟩
    exact Core.mk_realises 17409 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact100))
-- 100000000100001: sum(appert-space, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (T1Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(SequentialSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan))) := ⟨fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (16897 : Nat).testBit i.val) :=
  Core.mk_realises 16897 (dec_true fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16897 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises72⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Appert) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 16897 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact109)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact114)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact115))
-- 100000000110001: sum(arens-space, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan))) ∧ (SequentialSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan))) := ⟨fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (17921 : Nat).testBit i.val) :=
  Core.mk_realises 17921 (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_true fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17921 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises73⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 17921 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact124)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact125)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact129)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact130))
-- 110001100100010: sum(collapsed-spine, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (T1Space ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (CompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (CountablyCompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (8803 : Nat).testBit i.val) :=
  Core.mk_realises 8803 (dec_true fact131) (dec_true fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_true fact136) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_true fact144) (dec_false fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8803 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises151⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CollapsedSpine.Compactification) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 8803 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact131)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact135)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact136)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact139)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact141)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact143)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact145))
-- 110001101100010: co-weak-p-point-deletion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (T1Space TopologyByExample.CoWeakPPointDeletion) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoWeakPPointDeletion) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CoWeakPPointDeletion)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.CoWeakPPointDeletion)) ∧ (¬(T2Space TopologyByExample.CoWeakPPointDeletion)) ∧ (CompactSpace TopologyByExample.CoWeakPPointDeletion) ∧ (CountablyCompactSpace TopologyByExample.CoWeakPPointDeletion) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.CoWeakPPointDeletion)) ∧ (LocallyCompactSpace TopologyByExample.CoWeakPPointDeletion) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CoWeakPPointDeletion) ∧ (¬(SequentialSpace TopologyByExample.CoWeakPPointDeletion)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CoWeakPPointDeletion)) ∧ (¬(FirstCountableTopology TopologyByExample.CoWeakPPointDeletion)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoWeakPPointDeletion) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CoWeakPPointDeletion)) := ⟨Shared02.fact23, Shared02.fact30, Shared02.fact24, Shared02.fact35, Shared02.fact31, Shared02.fact27, Shared02.fact29, Shared02.fact25, Shared02.fact36, Shared02.fact26, Shared02.fact33, Shared02.fact34, Shared02.fact32, Shared02.fact21, Shared02.fact28⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.CoWeakPPointDeletion) = (fun i ↦ (9059 : Nat).testBit i.val) :=
  Core.mk_realises 9059 (dec_true Shared02.fact23) (dec_true Shared02.fact30) (dec_false Shared02.fact24) (dec_false Shared02.fact35) (dec_false Shared02.fact31) (dec_true Shared02.fact27) (dec_true Shared02.fact29) (dec_false Shared02.fact25) (dec_true Shared02.fact36) (dec_true Shared02.fact26) (dec_false Shared02.fact33) (dec_false Shared02.fact34) (dec_false Shared02.fact32) (dec_true Shared02.fact21) (dec_false Shared02.fact28)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (9059 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CoWeakPPointDeletion), inferInstance, realises155⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CoWeakPPointDeletion)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CoWeakPPointDeletion), inferInstance, ?_⟩
    exact Core.mk_realises 9059 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared02.fact23)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared02.fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared02.fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared02.fact31)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact27)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact25)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact36)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared02.fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared02.fact32)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr Shared02.fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact28))
-- 111000000110001: sum(arens-space, van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (SequentialSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨fact146, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (17927 : Nat).testBit i.val) :=
  Core.mk_realises 17927 (dec_true fact146) (dec_true fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17927 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, realises159⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, ?_⟩
    exact Core.mk_realises 17927 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact146)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact148)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact153)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact154)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact155)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact156)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact159)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact160)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact161))
-- 111100000110001: sum(cross-fan, arens-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))) := ⟨fact162, fact163, fact164, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)) = (fun i ↦ (17935 : Nat).testBit i.val) :=
  Core.mk_realises 17935 (dec_true fact162) (dec_true fact163) (dec_true fact164) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_true fact172) (dec_true fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_true fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17935 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)), inferInstance, realises174⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.ArensSpace)), inferInstance, ?_⟩
    exact Core.mk_realises 17935 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact162)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact163)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact164)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact166)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact167)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact168)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact169)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact170)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact171)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact172)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact173)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact174)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact175)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact176)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact177))
-- 111110000110001: arens-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (T1Space TopologyByExample.ArensSpace) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ArensSpace) ∧ (TopologyByExample.KCSquare TopologyByExample.ArensSpace) ∧ (T2Space TopologyByExample.ArensSpace) ∧ (¬(CompactSpace TopologyByExample.ArensSpace)) ∧ (¬(CountablyCompactSpace TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.ArensSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ArensSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ArensSpace) ∧ (SequentialSpace TopologyByExample.ArensSpace) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ArensSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.ArensSpace)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ArensSpace)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) := ⟨fact85, fact147, fact62, fact165, fact9, fact16, fact22, fact26, fact29, fact63, fact11, fact13, fact14, fact35, fact12⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.ArensSpace) = (fun i ↦ (17951 : Nat).testBit i.val) :=
  Core.mk_realises 17951 (dec_true fact85) (dec_true fact147) (dec_true fact62) (dec_true fact165) (dec_true fact9) (dec_false fact16) (dec_false fact22) (dec_false fact26) (dec_false fact29) (dec_true fact63) (dec_true fact11) (dec_false fact13) (dec_false fact14) (dec_false fact35) (dec_true fact12)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17951 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ArensSpace), inferInstance, realises188⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ArensSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ArensSpace), inferInstance, ?_⟩
    exact Core.mk_realises 17951 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact147)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact62)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact165)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact29)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact63)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact12))
-- 111110010100011: appert-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (T1Space TopologyByExample.Appert) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Appert) ∧ (TopologyByExample.KCSpace TopologyByExample.Appert) ∧ (TopologyByExample.KCSquare TopologyByExample.Appert) ∧ (T2Space TopologyByExample.Appert) ∧ (¬(CompactSpace TopologyByExample.Appert)) ∧ (¬(CountablyCompactSpace TopologyByExample.Appert)) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.Appert) ∧ (¬(LocallyCompactSpace TopologyByExample.Appert)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Appert) ∧ (¬(SequentialSpace TopologyByExample.Appert)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.Appert)) ∧ (¬(FirstCountableTopology TopologyByExample.Appert)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Appert) := ⟨Shared02.fact4, Shared02.fact20, Shared02.fact17, fact178, Shared02.fact3, Shared02.fact8, Shared02.fact13, Shared02.fact0, Shared02.fact18, Shared02.fact1, Shared02.fact19, Shared02.fact15, Shared02.fact16, Shared02.fact14, Shared02.fact11⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow (TopologyByExample.Appert) = (fun i ↦ (25247 : Nat).testBit i.val) :=
  Core.mk_realises 25247 (dec_true Shared02.fact4) (dec_true Shared02.fact20) (dec_true Shared02.fact17) (dec_true fact178) (dec_true Shared02.fact3) (dec_false Shared02.fact8) (dec_false Shared02.fact13) (dec_true Shared02.fact0) (dec_false Shared02.fact18) (dec_true Shared02.fact1) (dec_false Shared02.fact19) (dec_false Shared02.fact15) (dec_false Shared02.fact16) (dec_true Shared02.fact14) (dec_true Shared02.fact11)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (25247 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Appert), inferInstance, realises197⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Appert)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Appert), inferInstance, ?_⟩
    exact Core.mk_realises 25247 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared02.fact4)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared02.fact20)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared02.fact17)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact178)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared02.fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact13)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact18)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared02.fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared02.fact16)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr Shared02.fact14)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared02.fact11))
end TopologyByExample.Slices.WeakSeparation.Witnesses
