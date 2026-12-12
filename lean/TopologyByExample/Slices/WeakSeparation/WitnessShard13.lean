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
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RankExtension
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.Telophase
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
import TopologyByExample.Theorems.ScatteredGaps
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
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp1 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)
private noncomputable abbrev sp2 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp3 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)
private noncomputable abbrev sp4 := (TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)
private noncomputable abbrev sp5 := (Circle × Circle) ⊕ (TopologyByExample.RankExtension)
private noncomputable abbrev sp6 := (ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ℚ
private theorem fact0 : ¬(T1Space (sp3)) :=
  propLogic43 _ _ _ Shared00.fact132 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic43 _ _ _ Shared00.fact138 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic43 _ _ _ Shared00.fact110 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic43 _ _ _ Shared00.fact111 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact4 : ¬(T2Space (sp3)) :=
  propLogic43 _ _ _ Shared00.fact137 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact5 : ¬(CompactSpace (sp3)) :=
  propLogic43 _ _ _ Shared00.fact92 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact6 : ¬(CountablyCompactSpace (sp3)) :=
  propLogic43 _ _ _ Shared00.fact99 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.RankExtension) :=
  propLogic0 _ _ Shared00.fact139 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.RankExtension)))
private theorem fact8 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic55 _ _ _ fact7 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact9 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic55 _ _ _ Shared00.fact150 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact10 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic55 _ _ _ Shared00.fact139 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact11 : ¬(SequentialSpace (sp3)) :=
  propLogic55 _ _ _ Shared00.fact147 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact12 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic55 _ _ _ Shared00.fact148 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact13 : ¬(FirstCountableTopology (sp3)) :=
  propLogic55 _ _ _ Shared00.fact146 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact14 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic43 _ _ _ Shared00.fact131 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact15 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic41 _ _ _ Shared00.fact95 Shared00.fact141 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.RankExtension)))
private theorem fact16 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
private theorem fact17 : ¬(T1Space TopologyByExample.RealScottSpace) :=
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact18 : ¬(T1Space (sp1)) :=
  propLogic43 _ _ _ fact17 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact19 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.RealScottSpace) :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact20 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic43 _ _ _ fact19 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact21 : T0Space TopologyByExample.RealScottSpace := inferInstance
private theorem fact22 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic64 _ _ _ fact21 fact16 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact23 : ¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact24 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic43 _ _ _ fact23 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact25 : ¬(TopologyByExample.KCSquare TopologyByExample.RealScottSpace) :=
  propLogic5 _ _ fact23 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.RealScottSpace)))
private theorem fact26 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic43 _ _ _ fact25 («conditional_rule.sum-kc-square» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact27 : ¬(T2Space TopologyByExample.RealScottSpace) :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact28 : ¬(T2Space (sp1)) :=
  propLogic43 _ _ _ fact27 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact29 : ¬(CompactSpace (sp1)) :=
  propLogic55 _ _ _ Shared00.fact59 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact30 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
private theorem fact31 : LindelofSpace TopologyByExample.RealScottSpace :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RealScottSpace)))
private theorem fact32 : ¬(CompactSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_compactSpace
private theorem fact33 : ¬(CountablyCompactSpace TopologyByExample.RealScottSpace) :=
  propLogic29 _ _ _ fact31 fact32 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact34 : ¬(CountablyCompactSpace (sp1)) :=
  propLogic43 _ _ _ fact33 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact35 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
private theorem fact36 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact37 : WeaklyLocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact38 : ¬(Countable TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_countable
private theorem fact39 : ¬(AlexandrovDiscrete TopologyByExample.RealScottSpace) :=
  propLogic89 _ _ _ _ fact21 fact30 fact38 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact40 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.RealScottSpace) :=
  propLogic38 _ _ _ fact37 fact39 (fun _ _ ↦ «conditional_rule.anticompact-weakly-locally-compact-implies-alexandrov» (X := (TopologyByExample.RealScottSpace)))
private theorem fact41 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic43 _ _ _ fact40 («conditional_rule.sum-anticompact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact42 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic55 _ _ _ Shared00.fact72 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact43 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
private theorem fact44 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic41 _ _ _ fact43 Shared00.fact57 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact45 : ¬(SequentialSpace (sp1)) :=
  propLogic55 _ _ _ Shared00.fact67 («conditional_rule.sum-sequential» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact46 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic55 _ _ _ Shared00.fact68 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact47 : ¬(FirstCountableTopology (sp1)) :=
  propLogic55 _ _ _ Shared00.fact66 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact48 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealScottSpace) :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact49 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RealScottSpace)))
private theorem fact50 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic43 _ _ _ fact49 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact51 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic55 _ _ _ Shared00.fact62 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact52 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact53 : FrechetUrysohnSpace TopologyByExample.RealScottSpace :=
  propLogic3 _ _ fact52 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RealScottSpace)))
private theorem fact54 : SequentialSpace TopologyByExample.RealScottSpace :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.RealScottSpace)))
private theorem fact55 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.RealScottSpace :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact56 : TopologyByExample.CountablyTightSpace TopologyByExample.RealScottSpace :=
  propLogic6 _ _ fact55 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.RealScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition57 : Nonempty ℚ := by
  have h103 : Nonempty ℚ := inferInstance
  exact h103
private theorem fact58 : ¬(T1Space (sp7)) :=
  have _h104 : Nonempty ℚ := condition57
  propLogic82 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact59 : ¬(T1Space (sp0)) :=
  propLogic56 _ _ _ fact58 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact60 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic5 _ _ fact58 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp7)))
private theorem fact61 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic56 _ _ _ fact60 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact62 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h113 : Nonempty ℚ := condition57
  propLogic82 _ («conditional_rule.open-extension-not-kc-space» (X := (ℚ)))
private theorem fact63 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic56 _ _ _ fact62 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact64 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (sp7)))
private theorem fact65 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic56 _ _ _ fact64 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact66 : ¬(T2Space (sp7)) :=
  have _h122 : Nonempty ℚ := condition57
  propLogic82 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact67 : ¬(T2Space (sp0)) :=
  propLogic56 _ _ _ fact66 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact68 : CompactSpace (sp7) :=
  propLogic11 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact69 : CompactSpace (sp0) :=
  propLogic58 _ _ _ Shared03.fact72 fact68 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact70 : CountablyCompactSpace (sp7) :=
  propLogic11 _ («conditional_rule.open-extension-countably-compact» (X := (ℚ)))
private theorem fact71 : CountablyCompactSpace (sp0) :=
  propLogic58 _ _ _ Shared03.fact82 fact70 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact72 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic57 _ _ _ Shared03.fact76 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact73 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic52 _ _ Shared00.fact159 («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
private theorem fact74 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic56 _ _ _ fact73 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact75 : TopologyByExample.CoherentSpace ℚ :=
  propLogic6 _ _ Shared00.fact158 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℚ)))
private theorem fact76 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic19 _ _ fact75 («conditional_rule.open-extension-coherent» (X := (ℚ)))
private theorem fact77 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic58 _ _ _ Shared03.fact79 fact76 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact78 : SequentialSpace ℚ :=
  propLogic3 _ _ Shared00.fact156 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℚ)))
private theorem fact79 : SequentialSpace (sp7) :=
  propLogic19 _ _ fact78 («conditional_rule.open-extension-sequential» (X := (ℚ)))
private theorem fact80 : SequentialSpace (sp0) :=
  propLogic58 _ _ _ Shared03.fact80 fact79 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact81 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic57 _ _ _ Shared03.fact85 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact82 : ¬(FirstCountableTopology (sp0)) :=
  propLogic57 _ _ _ Shared03.fact86 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact83 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic57 _ _ _ Shared03.fact93 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact84 : Countable ℚ := inferInstance
private theorem fact85 : TopologyByExample.HereditarilySeparableSpace ℚ :=
  propLogic3 _ _ fact84 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℚ)))
private theorem fact86 : TopologyByExample.CountablyTightSpace ℚ :=
  propLogic6 _ _ fact85 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℚ)))
private theorem fact87 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic19 _ _ fact86 («conditional_rule.open-extension-countable-tightness» (X := (ℚ)))
private theorem fact88 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic58 _ _ _ Shared03.fact81 fact87 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact89 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
private theorem fact90 : ¬(Finite ℚ) :=
  propLogic5 _ _ fact89 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
private theorem fact91 : ¬(Finite (sp7)) :=
  propLogic52 _ _ fact90 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact92 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic35 _ _ _ fact68 fact91 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (sp7)))
private theorem fact93 : FrechetUrysohnSpace (sp7) :=
  propLogic6 _ _ Shared00.fact156 (fun _ ↦ «conditional_rule.open-extension-frechet-urysohn» (X := (ℚ)))
private theorem fact94 : FirstCountableTopology (sp7) :=
  propLogic19 _ _ Shared00.fact155 («conditional_rule.open-extension-first-countable» (X := (ℚ)))
private theorem fact95 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h177 : Nonempty ℚ := condition57
  propLogic82 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℚ)))
private theorem fact96 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact97 : T1Space (sp2) :=
  propLogic41 _ _ _ Shared00.fact246 Shared03.fact94 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact98 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic43 _ _ _ Shared00.fact248 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact99 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic43 _ _ _ Shared00.fact238 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact100 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic43 _ _ _ Shared00.fact239 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact101 : ¬(T2Space (sp2)) :=
  propLogic43 _ _ _ Shared00.fact247 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact102 : CompactSpace (sp2) :=
  propLogic41 _ _ _ Shared00.fact231 Shared03.fact72 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact103 : CountablyCompactSpace (sp2) :=
  propLogic41 _ _ _ Shared00.fact235 Shared03.fact82 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact104 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic55 _ _ _ Shared03.fact76 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact105 : LocallyCompactSpace (sp2) :=
  propLogic41 _ _ _ Shared00.fact240 Shared03.fact90 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact106 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic43 _ _ _ Shared00.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact107 : SequentialSpace (sp2) :=
  propLogic41 _ _ _ Shared00.fact242 Shared03.fact80 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact108 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic55 _ _ _ Shared03.fact85 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact109 : ¬(FirstCountableTopology (sp2)) :=
  propLogic55 _ _ _ Shared03.fact86 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact110 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic55 _ _ _ Shared03.fact93 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact111 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic41 _ _ _ Shared00.fact234 Shared03.fact81 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact112 : T1Space (sp6) :=
  propLogic41 _ _ _ Shared02.fact170 Shared00.fact151 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact113 : TopologyByExample.UniqueSequentialLimitsSpace (sp6) :=
  propLogic41 _ _ _ Shared02.fact173 Shared00.fact143 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact114 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic55 _ _ _ Shared00.fact144 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact115 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic55 _ _ _ Shared00.fact149 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact116 : ¬(T2Space (sp6)) :=
  propLogic55 _ _ _ Shared00.fact145 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact117 : ¬(CompactSpace (sp6)) :=
  propLogic43 _ _ _ Shared02.fact146 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact118 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic43 _ _ _ Shared02.fact155 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact119 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic43 _ _ _ Shared02.fact139 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact120 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic55 _ _ _ Shared00.fact150 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact121 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic55 _ _ _ Shared00.fact139 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact122 : ¬(SequentialSpace (sp6)) :=
  propLogic55 _ _ _ Shared00.fact147 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact123 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic55 _ _ _ Shared00.fact148 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact124 : ¬(FirstCountableTopology (sp6)) :=
  propLogic55 _ _ _ Shared00.fact146 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact125 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic43 _ _ _ Shared02.fact168 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact126 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic41 _ _ _ Shared02.fact151 Shared00.fact141 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RankExtension)))
private theorem fact127 : T1Space (sp5) :=
  propLogic58 _ _ _ Shared03.fact213 Shared00.fact151 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact128 : TopologyByExample.UniqueSequentialLimitsSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact216 Shared00.fact143 («conditional_rule.sum-unique-sequential-limits» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact129 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic56 _ _ _ Shared00.fact144 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact130 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic56 _ _ _ Shared00.fact149 («conditional_rule.sum-kc-square» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact131 : ¬(T2Space (sp5)) :=
  propLogic56 _ _ _ Shared00.fact145 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact132 : CompactSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact198 Shared00.fact140 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact133 : CountablyCompactSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact204 Shared00.fact142 («conditional_rule.sum-countably-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact134 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic56 _ _ _ fact7 («conditional_rule.sum-anticompact» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact135 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic56 _ _ _ Shared00.fact150 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact136 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic56 _ _ _ Shared00.fact139 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact137 : ¬(SequentialSpace (sp5)) :=
  propLogic56 _ _ _ Shared00.fact147 («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact138 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic56 _ _ _ Shared00.fact148 («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact139 : ¬(FirstCountableTopology (sp5)) :=
  propLogic56 _ _ _ Shared00.fact146 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact140 : TopologyByExample.ScatteredSpace TopologyByExample.RankExtension := TopologyByExample.ScatteredGaps.rank
private theorem fact141 : SeqCompactSpace TopologyByExample.RankExtension :=
  propLogic33 _ _ _ Shared00.fact140 fact140 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.RankExtension)))
private theorem fact142 : ¬(Finite TopologyByExample.RankExtension) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.RankExtension)))
private theorem fact143 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RankExtension) :=
  propLogic7 _ _ _ fact141 fact142 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.RankExtension)))
private theorem fact144 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic56 _ _ _ fact143 («conditional_rule.sum-sequentially-discrete» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact145 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic58 _ _ _ Shared03.fact202 Shared00.fact141 («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (TopologyByExample.RankExtension)))
private theorem fact146 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem fact147 : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogic6 _ _ fact146 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact148 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact147 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact149 : R0Space TopologyByExample.SequentialFan :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact150 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem fact151 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact150 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact152 : T0Space TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact151 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact153 : T1Space TopologyByExample.SequentialFan :=
  propLogic33 _ _ _ fact149 fact152 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact154 : T25Space TopologyByExample.SequentialFan :=
  propLogic31 _ _ _ fact152 fact148 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem fact155 : T2Space TopologyByExample.SequentialFan :=
  propLogic6 _ _ fact154 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact156 : TopologyByExample.KCSpace TopologyByExample.SequentialFan :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.SequentialFan)))
private theorem fact157 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.SequentialFan)))
private theorem fact158 : TopologyByExample.KCSquare TopologyByExample.SequentialFan :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.SequentialFan)))
private theorem fact159 : Countable TopologyByExample.SequentialFan := inferInstance
private theorem fact160 : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact159 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem fact161 : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogic17 _ _ _ fact148 fact160 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem fact162 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact163 : ¬(CountablyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic37 _ _ _ fact161 fact162 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact164 : ¬(CompactSpace TopologyByExample.SequentialFan) :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact165 : FrechetUrysohnSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instFrechetUrysohnSpace
private theorem fact166 : SequentialSpace TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SequentialFan)))
private theorem fact167 : ¬(AlexandrovDiscrete TopologyByExample.SequentialFan) :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact168 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SequentialFan :=
  propLogic71 _ _ _ fact166 fact167 (fun _ h2 ↦ «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.SequentialFan)) (h2 := h2))
private theorem fact169 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.SequentialFan) :=
  propLogic9 _ _ fact168 (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (TopologyByExample.SequentialFan)))
private theorem fact170 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic7 _ _ _ fact161 fact162 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact171 : ¬(LocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact172 : TopologyByExample.CoherentSpace TopologyByExample.SequentialFan :=
  propLogic6 _ _ fact156 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.SequentialFan)))
private theorem fact173 : ¬(DiscreteTopology TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact174 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.SequentialFan) :=
  propLogic7 _ _ _ fact165 fact173 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact175 : TopologyByExample.CountablyTightSpace TopologyByExample.SequentialFan :=
  propLogic6 _ _ fact166 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.SequentialFan)))
private theorem fact176 : TopologyByExample.UniqueSequentialLimitsSpace ℚ :=
  propLogic3 _ _ Shared00.fact158 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (ℚ)))
private theorem fact177 : TopologyByExample.KCSquare ℚ :=
  propLogic6 _ _ Shared00.fact157 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (ℚ)))
private theorem fact178 : ¬(CompactSpace ℚ) :=
  propLogic0 _ _ Shared00.fact152 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
private theorem fact179 : LindelofSpace ℚ :=
  propLogic3 _ _ fact84 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℚ)))
private theorem fact180 : ¬(CountablyCompactSpace ℚ) :=
  propLogic29 _ _ _ fact179 fact178 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℚ)))
private theorem fact181 : ¬(TopologyByExample.AnticompactSpace ℚ) :=
  propLogic37 _ _ _ Shared00.fact161 Shared00.fact160 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (ℚ)))
private theorem fact182 : T1Space (sp4) :=
  propLogic58 _ _ _ Shared00.fact74 Shared00.fact180 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact183 : TopologyByExample.UniqueSequentialLimitsSpace (sp4) :=
  propLogic58 _ _ _ Shared00.fact75 Shared00.fact190 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact184 : TopologyByExample.KCSpace (sp4) :=
  propLogic58 _ _ _ Shared00.fact69 Shared00.fact170 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact185 : TopologyByExample.KCSquare (sp4) :=
  propLogic58 _ _ _ Shared00.fact70 Shared00.fact184 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact186 : T2Space (sp4) :=
  propLogic58 _ _ _ Shared00.fact65 Shared00.fact169 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact187 : ¬(CompactSpace (sp4)) :=
  propLogic57 _ _ _ Shared00.fact59 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact188 : CountablyCompactSpace (sp4) :=
  propLogic58 _ _ _ Shared00.fact63 Shared00.fact177 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact189 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic56 _ _ _ Shared00.fact166 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact190 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic57 _ _ _ Shared00.fact72 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact191 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic58 _ _ _ Shared00.fact57 Shared00.fact171 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact192 : ¬(SequentialSpace (sp4)) :=
  propLogic57 _ _ _ Shared00.fact67 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact193 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic57 _ _ _ Shared00.fact68 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact194 : ¬(FirstCountableTopology (sp4)) :=
  propLogic57 _ _ _ Shared00.fact66 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact195 : TopologyByExample.SequentiallyDiscreteSpace (sp4) :=
  propLogic58 _ _ _ Shared00.fact73 Shared00.fact182 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact196 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic57 _ _ _ Shared00.fact62 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
-- 000000000000001: sum(odd-even, rank-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)) = (fun i ↦ (16384 : Nat).testBit i.val) :=
  Core.mk_realises 16384 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_true fact15)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16384 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)), inferInstance, realises1⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.RankExtension)), inferInstance, ?_⟩
    exact Core.mk_realises 16384 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact14)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact15))
-- 000000000100000: sum(real-scott, novak-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(SequentialSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)))) := ⟨fact18, fact20, fact24, fact26, fact28, fact29, fact34, fact41, fact42, fact44, fact45, fact46, fact47, fact50, fact51⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)) = (fun i ↦ (512 : Nat).testBit i.val) :=
  Core.mk_realises 512 (dec_false fact18) (dec_false fact20) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact29) (dec_false fact34) (dec_false fact41) (dec_false fact42) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact50) (dec_false fact51)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (512 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, realises5⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, ?_⟩
    exact Core.mk_realises 512 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact51))
-- 000000001111101: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (¬(CountablyCompactSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (SequentialSpace TopologyByExample.RealScottSpace) ∧ (FrechetUrysohnSpace TopologyByExample.RealScottSpace) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.RealScottSpace) := ⟨fact17, fact19, fact23, fact25, fact27, fact32, fact33, fact40, fact36, fact43, fact54, fact53, fact52, fact49, fact56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (24320 : Nat).testBit i.val) :=
  Core.mk_realises 24320 (dec_false fact17) (dec_false fact19) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false fact32) (dec_false fact33) (dec_false fact40) (dec_true fact36) (dec_true fact43) (dec_true fact54) (dec_true fact53) (dec_true fact52) (dec_false fact49) (dec_true fact56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24320 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.RealScottSpace), inferInstance, realises19⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.RealScottSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.RealScottSpace), inferInstance, ?_⟩
    exact Core.mk_realises 24320 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact36)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact53)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact56))
-- 000001100110001: sum(franklin-compact, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))) := ⟨fact59, fact61, fact63, fact65, fact67, fact69, fact71, fact72, fact74, fact77, fact80, fact81, fact82, fact83, fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (18016 : Nat).testBit i.val) :=
  Core.mk_realises 18016 (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_false fact65) (dec_false fact67) (dec_true fact69) (dec_true fact71) (dec_false fact72) (dec_false fact74) (dec_true fact77) (dec_true fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_true fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18016 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, realises52⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, ?_⟩
    exact Core.mk_realises 18016 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact67)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact69)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact77)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact88))
-- 000001100111101: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (CountablyCompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ)) ∧ (SequentialSpace (TopologyByExample.OpenExtension ℚ)) ∧ (FrechetUrysohnSpace (TopologyByExample.OpenExtension ℚ)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension ℚ)) := ⟨fact58, fact60, fact62, fact64, fact66, fact68, fact70, fact92, fact73, fact76, fact79, fact93, fact94, fact96, fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (24160 : Nat).testBit i.val) :=
  Core.mk_realises 24160 (dec_false fact58) (dec_false fact60) (dec_false fact62) (dec_false fact64) (dec_false fact66) (dec_true fact68) (dec_true fact70) (dec_false fact92) (dec_false fact73) (dec_true fact76) (dec_true fact79) (dec_true fact93) (dec_true fact94) (dec_false fact96) (dec_true fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24160 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, realises54⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OpenExtension ℚ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OpenExtension ℚ), inferInstance, ?_⟩
    exact Core.mk_realises 24160 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact66)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact68)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact76)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact79)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact93)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact87))
-- 100001101010001: sum(telophase, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (17761 : Nat).testBit i.val) :=
  Core.mk_realises 17761 (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true fact102) (dec_true fact103) (dec_false fact104) (dec_true fact105) (dec_false fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17761 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises118⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 17761 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact104)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact110)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact111))
-- 100001101011101: telophase
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (T1Space TopologyByExample.Telophase) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.Telophase)) ∧ (¬(T2Space TopologyByExample.Telophase)) ∧ (CompactSpace TopologyByExample.Telophase) ∧ (CountablyCompactSpace TopologyByExample.Telophase) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.Telophase)) ∧ (LocallyCompactSpace TopologyByExample.Telophase) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase)) ∧ (SequentialSpace TopologyByExample.Telophase) ∧ (FrechetUrysohnSpace TopologyByExample.Telophase) ∧ (FirstCountableTopology TopologyByExample.Telophase) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Telophase)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Telophase) := ⟨Shared00.fact246, Shared00.fact248, Shared00.fact238, Shared00.fact239, Shared00.fact247, Shared00.fact231, Shared00.fact235, Shared00.fact229, Shared00.fact240, Shared00.fact228, Shared00.fact242, Shared00.fact237, Shared00.fact236, Shared00.fact245, Shared00.fact234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow (TopologyByExample.Telophase) = (fun i ↦ (23905 : Nat).testBit i.val) :=
  Core.mk_realises 23905 (dec_true Shared00.fact246) (dec_false Shared00.fact248) (dec_false Shared00.fact238) (dec_false Shared00.fact239) (dec_false Shared00.fact247) (dec_true Shared00.fact231) (dec_true Shared00.fact235) (dec_false Shared00.fact229) (dec_true Shared00.fact240) (dec_false Shared00.fact228) (dec_true Shared00.fact242) (dec_true Shared00.fact237) (dec_true Shared00.fact236) (dec_false Shared00.fact245) (dec_true Shared00.fact234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23905 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Telophase), inferInstance, realises120⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Telophase)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Telophase), inferInstance, ?_⟩
    exact Core.mk_realises 23905 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact246)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact248)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact238)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared00.fact239)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared00.fact247)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact231)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact235)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact229)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact240)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact228)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared00.fact242)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared00.fact237)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared00.fact236)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact245)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.fact234))
-- 110000000000001: sum(plane, rank-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension))) := ⟨fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)) = (fun i ↦ (16387 : Nat).testBit i.val) :=
  Core.mk_realises 16387 (dec_true fact112) (dec_true fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16387 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)), inferInstance, realises127⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.RankExtension)), inferInstance, ?_⟩
    exact Core.mk_realises 16387 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact112)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact125)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact126))
-- 110001100000001: sum(torus, rank-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (T1Space ((Circle × Circle) ⊕ (TopologyByExample.RankExtension))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension))) ∧ (CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension))) ∧ (¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)))) ∧ (TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.RankExtension))) := ⟨fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact144, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)) = (fun i ↦ (16483 : Nat).testBit i.val) :=
  Core.mk_realises 16483 (dec_true fact127) (dec_true fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_true fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact144) (dec_true fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16483 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × Circle) ⊕ (TopologyByExample.RankExtension)), inferInstance, realises147⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.RankExtension))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × Circle) ⊕ (TopologyByExample.RankExtension)), inferInstance, ?_⟩
    exact Core.mk_realises 16483 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact127)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact131)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact132)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact144)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact145))
-- 111110000111001: sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (T1Space TopologyByExample.SequentialFan) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.SequentialFan) ∧ (TopologyByExample.KCSpace TopologyByExample.SequentialFan) ∧ (TopologyByExample.KCSquare TopologyByExample.SequentialFan) ∧ (T2Space TopologyByExample.SequentialFan) ∧ (¬(CompactSpace TopologyByExample.SequentialFan)) ∧ (¬(CountablyCompactSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.SequentialFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.SequentialFan) ∧ (SequentialSpace TopologyByExample.SequentialFan) ∧ (FrechetUrysohnSpace TopologyByExample.SequentialFan) ∧ (¬(FirstCountableTopology TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.SequentialFan) := ⟨fact153, fact157, fact156, fact158, fact155, fact164, fact163, fact169, fact171, fact172, fact166, fact165, fact162, fact174, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow (TopologyByExample.SequentialFan) = (fun i ↦ (19999 : Nat).testBit i.val) :=
  Core.mk_realises 19999 (dec_true fact153) (dec_true fact157) (dec_true fact156) (dec_true fact158) (dec_true fact155) (dec_false fact164) (dec_false fact163) (dec_false fact169) (dec_false fact171) (dec_true fact172) (dec_true fact166) (dec_true fact165) (dec_false fact162) (dec_false fact174) (dec_true fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19999 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.SequentialFan), inferInstance, realises189⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.SequentialFan)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.SequentialFan), inferInstance, ?_⟩
    exact Core.mk_realises 19999 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact153)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact157)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact156)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact158)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact155)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact164)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact163)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact169)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact171)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact172)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact166)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact165)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact162)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact174)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact175))
-- 111110000111101: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (T1Space ℚ) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ℚ) ∧ (TopologyByExample.KCSpace ℚ) ∧ (TopologyByExample.KCSquare ℚ) ∧ (T2Space ℚ) ∧ (¬(CompactSpace ℚ)) ∧ (¬(CountablyCompactSpace ℚ)) ∧ (¬(TopologyByExample.AnticompactSpace ℚ)) ∧ (¬(LocallyCompactSpace ℚ)) ∧ (TopologyByExample.CoherentSpace ℚ) ∧ (SequentialSpace ℚ) ∧ (FrechetUrysohnSpace ℚ) ∧ (FirstCountableTopology ℚ) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ℚ)) ∧ (TopologyByExample.CountablyTightSpace ℚ) := ⟨Shared00.fact161, fact176, Shared00.fact158, fact177, Shared00.fact157, fact178, fact180, fact181, Shared00.fact159, fact75, fact78, Shared00.fact156, Shared00.fact155, Shared00.fact160, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (ℚ) = (fun i ↦ (24095 : Nat).testBit i.val) :=
  Core.mk_realises 24095 (dec_true Shared00.fact161) (dec_true fact176) (dec_true Shared00.fact158) (dec_true fact177) (dec_true Shared00.fact157) (dec_false fact178) (dec_false fact180) (dec_false fact181) (dec_false Shared00.fact159) (dec_true fact75) (dec_true fact78) (dec_true Shared00.fact156) (dec_true Shared00.fact155) (dec_false Shared00.fact160) (dec_true fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24095 : Nat).testBit i.val) := by
  first
  | exact ⟨(ℚ), inferInstance, realises190⟩
  | let smallEquiv := (equivShrink.{0} (ℚ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (ℚ), inferInstance, ?_⟩
    exact Core.mk_realises 24095 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact161)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact176)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared00.fact158)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact177)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared00.fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact178)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact180)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact181)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact159)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact75)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact78)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared00.fact156)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared00.fact155)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact160)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact86))
-- 111110100100010: sum(novak-space, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness201 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) := ⟨fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises201 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8799 : Nat).testBit i.val) :=
  Core.mk_realises 8799 (dec_true fact182) (dec_true fact183) (dec_true fact184) (dec_true fact185) (dec_true fact186) (dec_false fact187) (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_false fact196)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow201 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8799 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)), inferInstance, realises201⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8799 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact182)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact183)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact184)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact185)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact186)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact187)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact188)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact189)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact190)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact191)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact192)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact193)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact194)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact195)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact196))
-- 111111101100010: stone-cech-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (T1Space (Ultrafilter ℕ)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (Ultrafilter ℕ)) ∧ (TopologyByExample.KCSpace (Ultrafilter ℕ)) ∧ (TopologyByExample.KCSquare (Ultrafilter ℕ)) ∧ (T2Space (Ultrafilter ℕ)) ∧ (CompactSpace (Ultrafilter ℕ)) ∧ (CountablyCompactSpace (Ultrafilter ℕ)) ∧ (¬(TopologyByExample.AnticompactSpace (Ultrafilter ℕ))) ∧ (LocallyCompactSpace (Ultrafilter ℕ)) ∧ (TopologyByExample.CoherentSpace (Ultrafilter ℕ)) ∧ (¬(SequentialSpace (Ultrafilter ℕ))) ∧ (¬(FrechetUrysohnSpace (Ultrafilter ℕ))) ∧ (¬(FirstCountableTopology (Ultrafilter ℕ))) ∧ (TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ)) ∧ (¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) := ⟨Shared00.fact180, Shared00.fact190, Shared00.fact170, Shared00.fact184, Shared00.fact169, Shared00.fact162, Shared00.fact177, Shared00.fact166, Shared00.fact187, Shared00.fact171, Shared00.fact189, Shared00.fact183, Shared00.fact181, Shared00.fact182, Shared00.fact176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (Ultrafilter ℕ) = (fun i ↦ (9087 : Nat).testBit i.val) :=
  Core.mk_realises 9087 (dec_true Shared00.fact180) (dec_true Shared00.fact190) (dec_true Shared00.fact170) (dec_true Shared00.fact184) (dec_true Shared00.fact169) (dec_true Shared00.fact162) (dec_true Shared00.fact177) (dec_false Shared00.fact166) (dec_true Shared00.fact187) (dec_true Shared00.fact171) (dec_false Shared00.fact189) (dec_false Shared00.fact183) (dec_false Shared00.fact181) (dec_true Shared00.fact182) (dec_false Shared00.fact176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (9087 : Nat).testBit i.val) := by
  first
  | exact ⟨(Ultrafilter ℕ), inferInstance, realises213⟩
  | let smallEquiv := (equivShrink.{0} (Ultrafilter ℕ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Ultrafilter ℕ), inferInstance, ?_⟩
    exact Core.mk_realises 9087 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact180)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.fact190)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared00.fact170)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared00.fact184)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared00.fact169)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact162)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact177)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact166)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact187)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.fact171)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact189)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact183)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared00.fact181)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr Shared00.fact182)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact176))
end TopologyByExample.Slices.WeakSeparation.Witnesses
