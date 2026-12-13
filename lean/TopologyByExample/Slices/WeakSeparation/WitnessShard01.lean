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
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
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
import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FamilyMainClosures
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphInvariance
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev sp1 := (TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp2 := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev sp3 := (TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp4 := (TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp5 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev sp6 := (TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp7 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)
private noncomputable abbrev sp8 := (TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)
private noncomputable abbrev sp9 := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp10 := (ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev sp11 := (ℝ × ℝ) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : T1Space (sp3) :=
  propLogic42 _ _ _ Shared03.fact76 Shared00.fact248 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp11)) :=
  propLogic53 _ _ _ Shared02.fact20 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact2 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic53 _ _ _ fact1 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact3 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic53 _ _ _ Shared02.fact21 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic53 _ _ _ fact3 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact5 : ¬(TopologyByExample.KCSquare (sp11)) :=
  propLogic53 _ _ _ Shared02.fact32 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact6 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic53 _ _ _ fact5 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact7 : ¬(T2Space (sp11)) :=
  propLogic53 _ _ _ Shared02.fact31 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact8 : ¬(T2Space (sp3)) :=
  propLogic53 _ _ _ fact7 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact9 : ¬(CompactSpace (sp3)) :=
  propLogic53 _ _ _ Shared00.fact223 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact10 : ¬(CountablyCompactSpace (sp3)) :=
  propLogic53 _ _ _ Shared00.fact237 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact11 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact58 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact12 : LocallyCompactSpace (sp3) :=
  propLogic42 _ _ _ Shared03.fact72 Shared00.fact244 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact13 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic42 _ _ _ Shared03.fact61 Shared00.fact219 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact14 : SequentialSpace (sp11) :=
  propLogic42 _ _ _ Shared02.fact157 Shared02.fact28 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact15 : SequentialSpace (sp3) :=
  propLogic42 _ _ _ Shared03.fact62 fact14 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact16 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact67 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact17 : ¬(FirstCountableTopology (sp3)) :=
  propLogic44 _ _ _ Shared03.fact68 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact18 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact75 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact19 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic42 _ _ _ Shared03.fact63 Shared00.fact232 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact20 : ¬(TopologyByExample.AnticompactSpace (sp11)) :=
  propLogic53 _ _ _ Shared02.fact22 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact21 : FrechetUrysohnSpace (sp11) :=
  propLogic42 _ _ _ Shared02.fact153 Shared02.fact27 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact22 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h48 : Countable ℕ := inferInstance
  let : Countable ℕ := h48
  (by
    let X := ℕ
    let h_countable := h48
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
private theorem fact23 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
private theorem fact24 : FirstCountableTopology (sp11) :=
  propLogic42 _ _ _ Shared02.fact152 fact23 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact25 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp11)) :=
  propLogic53 _ _ _ Shared02.fact34 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact26 : T1Space (sp0) :=
  propLogic42 _ _ _ Shared03.fact37 Shared01.fact247 («conditional_rule.sum-t1» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact27 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic44 _ _ _ Shared03.fact38 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact28 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic44 _ _ _ Shared03.fact39 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact29 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic44 _ _ _ Shared03.fact49 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact30 : ¬(T2Space (sp0)) :=
  propLogic44 _ _ _ Shared03.fact53 («conditional_rule.sum-t2» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact31 : ¬(CompactSpace (sp0)) :=
  propLogic53 _ _ _ Shared01.fact225 («conditional_rule.sum-compact» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact32 : CountablyCompactSpace (sp0) :=
  propLogic42 _ _ _ Shared03.fact46 Shared01.fact230 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact33 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic44 _ _ _ Shared03.fact40 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact34 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic44 _ _ _ Shared03.fact50 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact35 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic42 _ _ _ Shared03.fact41 Shared01.fact224 («conditional_rule.sum-coherent» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact36 : SequentialSpace (sp0) :=
  propLogic42 _ _ _ Shared03.fact51 Shared01.fact239 («conditional_rule.sum-sequential» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact37 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic53 _ _ _ Shared01.fact234 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact38 : ¬(FirstCountableTopology (sp0)) :=
  propLogic53 _ _ _ Shared01.fact233 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact39 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic44 _ _ _ Shared03.fact52 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact40 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic42 _ _ _ Shared03.fact45 Shared01.fact228 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact41 : T1Space (sp7) :=
  propLogic42 _ _ _ Shared03.fact96 Shared03.fact37 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact42 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic53 _ _ _ Shared03.fact38 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact43 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic53 _ _ _ Shared03.fact39 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact44 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic53 _ _ _ Shared03.fact49 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact45 : ¬(T2Space (sp7)) :=
  propLogic53 _ _ _ Shared03.fact53 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact46 : ¬(CompactSpace (sp7)) :=
  propLogic44 _ _ _ Shared03.fact79 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact47 : CountablyCompactSpace (sp7) :=
  propLogic42 _ _ _ Shared03.fact90 Shared03.fact46 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact48 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic53 _ _ _ Shared03.fact40 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact49 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic53 _ _ _ Shared03.fact50 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact50 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic42 _ _ _ Shared03.fact85 Shared03.fact41 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact51 : SequentialSpace (sp7) :=
  propLogic42 _ _ _ Shared03.fact88 Shared03.fact51 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact52 : FrechetUrysohnSpace (sp7) :=
  propLogic42 _ _ _ Shared03.fact87 Shared03.fact48 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact53 : FirstCountableTopology (sp7) :=
  propLogic42 _ _ _ Shared03.fact86 Shared03.fact47 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact54 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic53 _ _ _ Shared03.fact52 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact55 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic42 _ _ _ Shared03.fact89 Shared03.fact45 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact56 : T1Space (sp1) :=
  propLogic42 _ _ _ Shared03.fact76 Shared01.fact212 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact57 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic53 _ _ _ Shared01.fact214 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact58 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic53 _ _ _ Shared01.fact199 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact59 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic53 _ _ _ Shared01.fact202 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact60 : ¬(T2Space (sp1)) :=
  propLogic53 _ _ _ Shared01.fact213 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact61 : ¬(CompactSpace (sp1)) :=
  propLogic53 _ _ _ Shared01.fact182 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact62 : CountablyCompactSpace (sp1) :=
  propLogic42 _ _ _ Shared03.fact64 Shared01.fact195 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact63 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic44 _ _ _ Shared03.fact58 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact64 : LocallyCompactSpace (sp1) :=
  propLogic42 _ _ _ Shared03.fact72 Shared01.fact208 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact65 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic42 _ _ _ Shared03.fact61 Shared01.fact180 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact66 : SequentialSpace (sp1) :=
  propLogic42 _ _ _ Shared03.fact62 Shared01.fact209 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact67 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic44 _ _ _ Shared03.fact67 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact68 : ¬(FirstCountableTopology (sp1)) :=
  propLogic44 _ _ _ Shared03.fact68 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact69 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic44 _ _ _ Shared03.fact75 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact70 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic42 _ _ _ Shared03.fact63 Shared01.fact190 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact71 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic53 _ _ _ Shared02.fact22 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact72 : FirstCountableTopology (sp9) :=
  propLogic42 _ _ _ Shared03.fact86 fact23 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact73 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic53 _ _ _ Shared02.fact34 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact74 : T1Space (sp4) :=
  propLogic66 _ _ _ Shared03.fact37 Shared03.fact76 («conditional_rule.sum-t1» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact75 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact38 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact76 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact39 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact77 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic65 _ _ _ Shared03.fact49 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact78 : ¬(T2Space (sp4)) :=
  propLogic65 _ _ _ Shared03.fact53 («conditional_rule.sum-t2» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact79 : CompactSpace (sp4) :=
  propLogic66 _ _ _ Shared03.fact42 Shared03.fact54 («conditional_rule.sum-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact80 : CountablyCompactSpace (sp4) :=
  propLogic66 _ _ _ Shared03.fact46 Shared03.fact64 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact81 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact40 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact82 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact50 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact83 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic66 _ _ _ Shared03.fact41 Shared03.fact61 («conditional_rule.sum-coherent» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact84 : SequentialSpace (sp4) :=
  propLogic66 _ _ _ Shared03.fact51 Shared03.fact62 («conditional_rule.sum-sequential» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact85 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic64 _ _ _ Shared03.fact67 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact86 : ¬(FirstCountableTopology (sp4)) :=
  propLogic64 _ _ _ Shared03.fact68 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact87 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic65 _ _ _ Shared03.fact52 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact88 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic66 _ _ _ Shared03.fact45 Shared03.fact63 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact89 : T1Space (sp6) :=
  propLogic42 _ _ _ Shared03.fact76 Shared02.fact19 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact90 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact20 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact91 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact21 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact92 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic53 _ _ _ Shared02.fact32 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact93 : ¬(T2Space (sp6)) :=
  propLogic53 _ _ _ Shared02.fact31 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact94 : CompactSpace (sp6) :=
  propLogic42 _ _ _ Shared03.fact54 Shared02.fact25 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact95 : CountablyCompactSpace (sp6) :=
  propLogic42 _ _ _ Shared03.fact64 Shared02.fact30 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact96 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact22 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact97 : LocallyCompactSpace (sp6) :=
  propLogic42 _ _ _ Shared03.fact72 Shared02.fact33 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact98 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic42 _ _ _ Shared03.fact61 Shared02.fact24 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact99 : SequentialSpace (sp6) :=
  propLogic42 _ _ _ Shared03.fact62 Shared02.fact28 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact100 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic44 _ _ _ Shared03.fact67 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact101 : ¬(FirstCountableTopology (sp6)) :=
  propLogic44 _ _ _ Shared03.fact68 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact102 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic53 _ _ _ Shared02.fact34 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact103 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic42 _ _ _ Shared03.fact63 Shared02.fact29 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact104 : T1Space (sp10) :=
  propLogic42 _ _ _ Shared02.fact162 Shared02.fact18 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact105 : TopologyByExample.UniqueSequentialLimitsSpace (sp10) :=
  propLogic42 _ _ _ Shared02.fact165 Shared02.fact9 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact106 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic53 _ _ _ Shared02.fact10 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact107 : ¬(TopologyByExample.KCSquare (sp10)) :=
  propLogic53 _ _ _ Shared02.fact15 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact108 : ¬(T2Space (sp10)) :=
  propLogic53 _ _ _ Shared02.fact11 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact109 : ¬(CompactSpace (sp10)) :=
  propLogic44 _ _ _ Shared02.fact137 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact110 : ¬(CountablyCompactSpace (sp10)) :=
  propLogic44 _ _ _ Shared02.fact146 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact111 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic53 _ _ _ Shared02.fact4 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact112 : LocallyCompactSpace (sp10) :=
  propLogic42 _ _ _ Shared02.fact156 Shared02.fact16 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact113 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic42 _ _ _ Shared02.fact135 Shared02.fact5 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact114 : ¬(SequentialSpace (sp10)) :=
  propLogic53 _ _ _ Shared02.fact13 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact115 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic53 _ _ _ Shared02.fact14 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact116 : ¬(FirstCountableTopology (sp10)) :=
  propLogic53 _ _ _ Shared02.fact12 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact117 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic44 _ _ _ Shared02.fact160 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact118 : ¬(TopologyByExample.CountablyTightSpace (sp10)) :=
  propLogic53 _ _ _ Shared02.fact6 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact119 : T1Space (sp2) :=
  propLogic42 _ _ _ Shared00.fact93 Shared02.fact18 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact120 : TopologyByExample.UniqueSequentialLimitsSpace (sp2) :=
  propLogic42 _ _ _ Shared00.fact94 Shared02.fact9 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact121 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic53 _ _ _ Shared02.fact10 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact122 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic53 _ _ _ Shared02.fact15 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact123 : ¬(T2Space (sp2)) :=
  propLogic53 _ _ _ Shared02.fact11 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact124 : ¬(CompactSpace (sp2)) :=
  propLogic44 _ _ _ Shared00.fact78 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact125 : CountablyCompactSpace (sp2) :=
  propLogic42 _ _ _ Shared00.fact82 Shared02.fact7 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact126 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic53 _ _ _ Shared02.fact4 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact127 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic44 _ _ _ Shared00.fact91 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact128 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic42 _ _ _ Shared00.fact76 Shared02.fact5 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact129 : ¬(SequentialSpace (sp2)) :=
  propLogic53 _ _ _ Shared02.fact13 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact130 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic53 _ _ _ Shared02.fact14 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact131 : ¬(FirstCountableTopology (sp2)) :=
  propLogic53 _ _ _ Shared02.fact12 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact132 : TopologyByExample.SequentiallyDiscreteSpace (sp2) :=
  propLogic42 _ _ _ Shared00.fact92 Shared02.fact8 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact133 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic53 _ _ _ Shared02.fact6 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact134 : T1Space (sp5) :=
  propLogic42 _ _ _ Shared03.fact96 Shared02.fact18 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact135 : TopologyByExample.UniqueSequentialLimitsSpace (sp5) :=
  propLogic42 _ _ _ Shared03.fact97 Shared02.fact9 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact136 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic53 _ _ _ Shared02.fact10 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact137 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic53 _ _ _ Shared02.fact15 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact138 : ¬(T2Space (sp5)) :=
  propLogic53 _ _ _ Shared02.fact11 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact139 : ¬(CompactSpace (sp5)) :=
  propLogic44 _ _ _ Shared03.fact79 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact140 : CountablyCompactSpace (sp5) :=
  propLogic42 _ _ _ Shared03.fact90 Shared02.fact7 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact141 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic53 _ _ _ Shared02.fact4 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact142 : LocallyCompactSpace (sp5) :=
  propLogic42 _ _ _ Shared03.fact94 Shared02.fact16 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact143 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic42 _ _ _ Shared03.fact85 Shared02.fact5 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact144 : ¬(SequentialSpace (sp5)) :=
  propLogic53 _ _ _ Shared02.fact13 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact145 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic53 _ _ _ Shared02.fact14 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact146 : ¬(FirstCountableTopology (sp5)) :=
  propLogic53 _ _ _ Shared02.fact12 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact147 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic44 _ _ _ Shared03.fact95 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact148 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic53 _ _ _ Shared02.fact6 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact149 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
private theorem fact150 : T1Space (sp8) :=
  propLogic66 _ _ _ fact149 Shared00.fact201 («conditional_rule.sum-t1» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact151 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact152 : TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic24 _ _ _ fact151 fact149 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact153 : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact152 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact154 : TopologyByExample.UniqueSequentialLimitsSpace (sp8) :=
  propLogic66 _ _ _ fact153 Shared00.fact211 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact155 : TopologyByExample.KCSpace (sp8) :=
  propLogic66 _ _ _ fact152 Shared00.fact191 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact156 : TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ) :=
  propLogic17 _ _ _ fact149 fact151 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact157 : TopologyByExample.KCSquare (sp8) :=
  propLogic66 _ _ _ fact156 Shared00.fact205 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact158 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
private theorem fact159 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact158 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact160 : ¬(T2Space (sp8)) :=
  propLogic65 _ _ _ fact159 («conditional_rule.sum-t2» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact161 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic37 _ _ _ fact156 fact159 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact162 : ¬(CompactSpace (sp8)) :=
  propLogic65 _ _ _ fact161 («conditional_rule.sum-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact163 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
private theorem fact164 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic29 _ _ _ fact163 fact161 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact165 : ¬(CountablyCompactSpace (sp8)) :=
  propLogic65 _ _ _ fact164 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact166 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic64 _ _ _ Shared00.fact187 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact167 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem fact168 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact169 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic59 _ _ _ _ fact151 fact149 fact168 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact170 : ¬(LocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact171 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic65 _ _ _ fact170 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact172 : TopologyByExample.CoherentSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact151 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact173 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic66 _ _ _ fact172 Shared00.fact192 («conditional_rule.sum-coherent» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact174 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h345 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h345
  (by
    let X := ℝ
    let h_uncountable := h345
    exact (TopologyByExample.FamilyMainClosures.cocountable_not_countablyTightSpace))
private theorem fact175 : ¬(SequentialSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact174 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact176 : ¬(SequentialSpace (sp8)) :=
  propLogic65 _ _ _ fact175 («conditional_rule.sum-sequential» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact177 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact175 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact178 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic65 _ _ _ fact177 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact179 : BaireSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
private theorem fact180 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic70 _ _ _ _ _ fact149 fact172 fact179 fact159 (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact181 : ¬(FirstCountableTopology (sp8)) :=
  propLogic65 _ _ _ fact180 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact182 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic24 _ _ _ fact151 fact149 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact183 : TopologyByExample.SequentiallyDiscreteSpace (sp8) :=
  propLogic66 _ _ _ fact182 Shared00.fact203 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact184 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic65 _ _ _ fact174 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
-- 100000001110001: sum(franklin-compact, sum(plane, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact0, fact2, fact4, fact6, fact8, fact9, fact10, fact11, fact12, fact13, fact15, fact16, fact17, fact18, fact19⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (18177 : Nat).testBit i.val) :=
  Core.mk_realises 18177 (dec_true fact0) (dec_false fact2) (dec_false fact4) (dec_false fact6) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_true fact12) (dec_true fact13) (dec_true fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_true fact19)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18177 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, realises83⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 18177 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact12)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact18)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact19))
-- 100000001111101: sum(plane, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) := ⟨Shared00.fact248, fact1, fact3, fact5, fact7, Shared00.fact223, Shared00.fact237, fact20, Shared00.fact244, Shared00.fact219, fact14, fact21, fact24, fact25, Shared00.fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (24321 : Nat).testBit i.val) :=
  Core.mk_realises 24321 (dec_true Shared00.fact248) (dec_false fact1) (dec_false fact3) (dec_false fact5) (dec_false fact7) (dec_false Shared00.fact223) (dec_false Shared00.fact237) (dec_false fact20) (dec_true Shared00.fact244) (dec_true Shared00.fact219) (dec_true fact14) (dec_true fact21) (dec_true fact24) (dec_false fact25) (dec_true Shared00.fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24321 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)), inferInstance, realises85⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 24321 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact248)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact223)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact237)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact244)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.fact219)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact14)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact21)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.fact232))
-- 100000100110001: sum(coherent-fan, sum(long-ray, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (T1Space ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17985 : Nat).testBit i.val) :=
  Core.mk_realises 17985 (dec_true fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_true fact32) (dec_false fact33) (dec_false fact34) (dec_true fact35) (dec_true fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_true fact40)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17985 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises93⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17985 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact40))
-- 100000100111101: sum(long-ray, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) := ⟨fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (24129 : Nat).testBit i.val) :=
  Core.mk_realises 24129 (dec_true fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_true fact47) (dec_false fact48) (dec_false fact49) (dec_true fact50) (dec_true fact51) (dec_true fact52) (dec_true fact53) (dec_false fact54) (dec_true fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24129 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises95⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 24129 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact50)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact51)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact52)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact55))
-- 100000101110001: sum(franklin-compact, sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (18241 : Nat).testBit i.val) :=
  Core.mk_realises 18241 (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_true fact64) (dec_true fact65) (dec_true fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_true fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18241 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, realises103⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 18241 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact63)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact64)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact69)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact70))
-- 100000101111101: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) := ⟨Shared01.fact212, Shared01.fact214, Shared01.fact199, Shared01.fact202, Shared01.fact213, Shared01.fact182, Shared01.fact195, fact71, Shared01.fact208, Shared01.fact180, Shared01.fact209, Shared01.fact196, fact72, fact73, Shared01.fact190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (24385 : Nat).testBit i.val) :=
  Core.mk_realises 24385 (dec_true Shared01.fact212) (dec_false Shared01.fact214) (dec_false Shared01.fact199) (dec_false Shared01.fact202) (dec_false Shared01.fact213) (dec_false Shared01.fact182) (dec_true Shared01.fact195) (dec_false fact71) (dec_true Shared01.fact208) (dec_true Shared01.fact180) (dec_true Shared01.fact209) (dec_true Shared01.fact196) (dec_true fact72) (dec_false fact73) (dec_true Shared01.fact190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24385 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, realises105⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 24385 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact212)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact214)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact199)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.fact202)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.fact213)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact182)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact195)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact208)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact180)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.fact209)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.fact196)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.fact190))
-- 100001100110001: sum(coherent-fan, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (T1Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18017 : Nat).testBit i.val) :=
  Core.mk_realises 18017 (dec_true fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_true fact79) (dec_true fact80) (dec_false fact81) (dec_false fact82) (dec_true fact83) (dec_true fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_true fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18017 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises113⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18017 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact78)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact79)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact82)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact87)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact88))
-- 100001100111101: coherent-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (T1Space TopologyByExample.CoherentFan) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoherentFan)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CoherentFan)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.CoherentFan)) ∧ (¬(T2Space TopologyByExample.CoherentFan)) ∧ (CompactSpace TopologyByExample.CoherentFan) ∧ (CountablyCompactSpace TopologyByExample.CoherentFan) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.CoherentFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.CoherentFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CoherentFan) ∧ (SequentialSpace TopologyByExample.CoherentFan) ∧ (FrechetUrysohnSpace TopologyByExample.CoherentFan) ∧ (FirstCountableTopology TopologyByExample.CoherentFan) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoherentFan)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.CoherentFan) := ⟨Shared03.fact37, Shared03.fact38, Shared03.fact39, Shared03.fact49, Shared03.fact53, Shared03.fact42, Shared03.fact46, Shared03.fact40, Shared03.fact50, Shared03.fact41, Shared03.fact51, Shared03.fact48, Shared03.fact47, Shared03.fact52, Shared03.fact45⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow (TopologyByExample.CoherentFan) = (fun i ↦ (24161 : Nat).testBit i.val) :=
  Core.mk_realises 24161 (dec_true Shared03.fact37) (dec_false Shared03.fact38) (dec_false Shared03.fact39) (dec_false Shared03.fact49) (dec_false Shared03.fact53) (dec_true Shared03.fact42) (dec_true Shared03.fact46) (dec_false Shared03.fact40) (dec_false Shared03.fact50) (dec_true Shared03.fact41) (dec_true Shared03.fact51) (dec_true Shared03.fact48) (dec_true Shared03.fact47) (dec_false Shared03.fact52) (dec_true Shared03.fact45)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24161 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CoherentFan), inferInstance, realises115⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CoherentFan)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CoherentFan), inferInstance, ?_⟩
    exact Core.mk_realises 24161 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared03.fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared03.fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared03.fact53)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact42)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact50)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared03.fact41)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact51)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared03.fact48)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared03.fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact52)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact45))
-- 100001101110001: sum(franklin-compact, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) := ⟨fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (18273 : Nat).testBit i.val) :=
  Core.mk_realises 18273 (dec_true fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_true fact94) (dec_true fact95) (dec_false fact96) (dec_true fact97) (dec_true fact98) (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18273 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, realises123⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 18273 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact93)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact94)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact97)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact98)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact103))
-- 100001101111101: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (T1Space (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSquare (CofiniteTopology ℕ))) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (CountablyCompactSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.AnticompactSpace (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℕ)) ∧ (SequentialSpace (CofiniteTopology ℕ)) ∧ (FrechetUrysohnSpace (CofiniteTopology ℕ)) ∧ (FirstCountableTopology (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.CountablyTightSpace (CofiniteTopology ℕ)) := ⟨Shared02.fact19, Shared02.fact20, Shared02.fact21, Shared02.fact32, Shared02.fact31, Shared02.fact25, Shared02.fact30, Shared02.fact22, Shared02.fact33, Shared02.fact24, Shared02.fact28, Shared02.fact27, fact23, Shared02.fact34, Shared02.fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (24417 : Nat).testBit i.val) :=
  Core.mk_realises 24417 (dec_true Shared02.fact19) (dec_false Shared02.fact20) (dec_false Shared02.fact21) (dec_false Shared02.fact32) (dec_false Shared02.fact31) (dec_true Shared02.fact25) (dec_true Shared02.fact30) (dec_false Shared02.fact22) (dec_true Shared02.fact33) (dec_true Shared02.fact24) (dec_true Shared02.fact28) (dec_true Shared02.fact27) (dec_true fact23) (dec_false Shared02.fact34) (dec_true Shared02.fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24417 : Nat).testBit i.val) := by
  first
  | exact ⟨(CofiniteTopology ℕ), inferInstance, realises125⟩
  | let smallEquiv := (equivShrink.{0} (CofiniteTopology ℕ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (CofiniteTopology ℕ), inferInstance, ?_⟩
    exact Core.mk_realises 24417 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared02.fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared02.fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared02.fact31)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact25)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact22)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact33)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared02.fact24)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared02.fact28)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared02.fact27)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact34)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared02.fact29))
-- 110000001100000: sum(plane, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (771 : Nat).testBit i.val) :=
  Core.mk_realises 771 (dec_true fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_true fact112) (dec_true fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (771 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises134⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 771 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact104)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact112)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact118))
-- 110000100100010: sum(novak-space, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (8771 : Nat).testBit i.val) :=
  Core.mk_realises 8771 (dec_true fact119) (dec_true fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_true fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_true fact132) (dec_false fact133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8771 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises141⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 8771 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact119)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact124)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact127)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact131)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact133))
-- 110000101100000: sum(long-ray, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (835 : Nat).testBit i.val) :=
  Core.mk_realises 835 (dec_true fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_false fact141) (dec_true fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (835 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises144⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 835 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact134)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact139)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact141)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact142)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact147)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact148))
-- 111100000100010: sum(cocountable-reals, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) := ⟨fact150, fact154, fact155, fact157, fact160, fact162, fact165, fact166, fact171, fact173, fact176, fact178, fact181, fact183, fact184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8719 : Nat).testBit i.val) :=
  Core.mk_realises 8719 (dec_true fact150) (dec_true fact154) (dec_true fact155) (dec_true fact157) (dec_false fact160) (dec_false fact162) (dec_false fact165) (dec_false fact166) (dec_false fact171) (dec_true fact173) (dec_false fact176) (dec_false fact178) (dec_false fact181) (dec_true fact183) (dec_false fact184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8719 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)), inferInstance, realises173⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8719 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact150)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact154)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact155)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact160)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact162)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact165)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact166)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact171)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact173)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact176)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact178)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact181)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact183)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact184))
end TopologyByExample.Slices.WeakSeparation.Witnesses
