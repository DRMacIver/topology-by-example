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
  propLogic37 _ _ _ Shared03.fact127 Shared01.fact194 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic38 _ _ _ Shared01.fact195 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic38 _ _ _ Shared03.fact240 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact3 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic38 _ _ _ fact2 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact4 : ¬(TopologyByExample.KCSquare (sp11)) :=
  propLogic38 _ _ _ Shared03.fact243 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact5 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic38 _ _ _ fact4 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact6 : ¬(T2Space (sp11)) :=
  propLogic38 _ _ _ Shared03.fact242 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact7 : ¬(T2Space (sp3)) :=
  propLogic38 _ _ _ fact6 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact8 : ¬(CompactSpace (sp3)) :=
  propLogic38 _ _ _ Shared01.fact175 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact9 : ¬(CountablyCompactSpace (sp3)) :=
  propLogic38 _ _ _ Shared01.fact186 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact10 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact109 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact11 : LocallyCompactSpace (sp3) :=
  propLogic37 _ _ _ Shared03.fact123 Shared01.fact191 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact12 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic37 _ _ _ Shared03.fact112 Shared01.fact171 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact13 : SequentialSpace (sp11) :=
  propLogic37 _ _ _ Shared00.fact148 Shared03.fact251 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact14 : SequentialSpace (sp3) :=
  propLogic37 _ _ _ Shared03.fact113 fact13 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact15 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact118 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact16 : ¬(FirstCountableTopology (sp3)) :=
  propLogic41 _ _ _ Shared03.fact119 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact17 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact126 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact18 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic37 _ _ _ Shared03.fact114 Shared01.fact181 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp11)))
private theorem fact19 : ¬(TopologyByExample.AnticompactSpace (sp11)) :=
  propLogic38 _ _ _ Shared01.fact24 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact20 : FrechetUrysohnSpace (sp11) :=
  propLogic37 _ _ _ Shared00.fact145 Shared03.fact237 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact21 : FirstCountableTopology (sp11) :=
  propLogic37 _ _ _ Shared00.fact144 Shared03.fact236 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact22 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp11)) :=
  propLogic38 _ _ _ Shared01.fact40 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact23 : T1Space (sp0) :=
  propLogic37 _ _ _ Shared02.fact16 Shared03.fact269 («conditional_rule.sum-t1» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact24 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact17 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact25 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact18 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact26 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic41 _ _ _ Shared02.fact27 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact27 : ¬(T2Space (sp0)) :=
  propLogic41 _ _ _ Shared02.fact30 («conditional_rule.sum-t2» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact28 : ¬(CompactSpace (sp0)) :=
  propLogic38 _ _ _ Shared03.fact261 («conditional_rule.sum-compact» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact29 : CountablyCompactSpace (sp0) :=
  propLogic37 _ _ _ Shared02.fact26 Shared03.fact263 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact30 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact19 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact31 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact28 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact32 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic37 _ _ _ Shared02.fact20 Shared03.fact260 («conditional_rule.sum-coherent» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact33 : SequentialSpace (sp0) :=
  propLogic37 _ _ _ Shared02.fact24 Shared03.fact267 («conditional_rule.sum-sequential» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact34 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic38 _ _ _ Shared03.fact265 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact35 : ¬(FirstCountableTopology (sp0)) :=
  propLogic38 _ _ _ Shared03.fact264 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact36 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic41 _ _ _ Shared02.fact29 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact37 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic37 _ _ _ Shared02.fact25 Shared03.fact262 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CoherentFan)) (Y := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))
private theorem fact38 : T1Space (sp7) :=
  propLogic37 _ _ _ Shared03.fact253 Shared02.fact16 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact39 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic38 _ _ _ Shared02.fact17 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact40 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic38 _ _ _ Shared02.fact18 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact41 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic38 _ _ _ Shared02.fact27 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact42 : ¬(T2Space (sp7)) :=
  propLogic38 _ _ _ Shared02.fact30 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact43 : ¬(CompactSpace (sp7)) :=
  propLogic41 _ _ _ Shared03.fact221 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact44 : CountablyCompactSpace (sp7) :=
  propLogic37 _ _ _ Shared03.fact232 Shared02.fact26 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact45 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic38 _ _ _ Shared02.fact19 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact46 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic38 _ _ _ Shared02.fact28 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact47 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic37 _ _ _ Shared03.fact217 Shared02.fact20 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact48 : SequentialSpace (sp7) :=
  propLogic37 _ _ _ Shared03.fact225 Shared02.fact24 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact49 : FrechetUrysohnSpace (sp7) :=
  propLogic37 _ _ _ Shared03.fact224 Shared02.fact23 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact50 : FirstCountableTopology (sp7) :=
  propLogic37 _ _ _ Shared03.fact223 Shared02.fact22 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact51 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic38 _ _ _ Shared02.fact29 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact52 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic37 _ _ _ Shared03.fact226 Shared02.fact25 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoherentFan)))
private theorem fact53 : T1Space (sp1) :=
  propLogic37 _ _ _ Shared03.fact127 Shared03.fact255 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact54 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic38 _ _ _ Shared03.fact258 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact55 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic38 _ _ _ Shared03.fact241 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact56 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic38 _ _ _ Shared03.fact244 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact57 : ¬(T2Space (sp1)) :=
  propLogic38 _ _ _ Shared03.fact256 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact58 : ¬(CompactSpace (sp1)) :=
  propLogic38 _ _ _ Shared03.fact222 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact59 : CountablyCompactSpace (sp1) :=
  propLogic37 _ _ _ Shared03.fact115 Shared03.fact235 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact60 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact109 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact61 : LocallyCompactSpace (sp1) :=
  propLogic37 _ _ _ Shared03.fact123 Shared03.fact250 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact62 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic37 _ _ _ Shared03.fact112 Shared03.fact220 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact63 : SequentialSpace (sp1) :=
  propLogic37 _ _ _ Shared03.fact113 Shared03.fact252 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact64 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact118 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact65 : ¬(FirstCountableTopology (sp1)) :=
  propLogic41 _ _ _ Shared03.fact119 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact66 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic41 _ _ _ Shared03.fact126 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact67 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic37 _ _ _ Shared03.fact114 Shared03.fact230 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp9)))
private theorem fact68 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic38 _ _ _ Shared01.fact24 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact69 : FirstCountableTopology (sp9) :=
  propLogic37 _ _ _ Shared03.fact223 Shared03.fact236 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact70 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic38 _ _ _ Shared01.fact40 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact71 : T1Space (sp4) :=
  propLogic61 _ _ _ Shared02.fact16 Shared03.fact127 («conditional_rule.sum-t1» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact72 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact17 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact73 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact18 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact74 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic60 _ _ _ Shared02.fact27 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact75 : ¬(T2Space (sp4)) :=
  propLogic60 _ _ _ Shared02.fact30 («conditional_rule.sum-t2» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact76 : CompactSpace (sp4) :=
  propLogic61 _ _ _ Shared02.fact21 Shared03.fact105 («conditional_rule.sum-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact77 : CountablyCompactSpace (sp4) :=
  propLogic61 _ _ _ Shared02.fact26 Shared03.fact115 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact78 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact19 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact79 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact28 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact80 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic61 _ _ _ Shared02.fact20 Shared03.fact112 («conditional_rule.sum-coherent» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact81 : SequentialSpace (sp4) :=
  propLogic61 _ _ _ Shared02.fact24 Shared03.fact113 («conditional_rule.sum-sequential» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact82 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic59 _ _ _ Shared03.fact118 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact83 : ¬(FirstCountableTopology (sp4)) :=
  propLogic59 _ _ _ Shared03.fact119 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact84 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact29 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact85 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic61 _ _ _ Shared02.fact25 Shared03.fact114 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact86 : T1Space (sp6) :=
  propLogic37 _ _ _ Shared03.fact127 Shared03.fact254 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact87 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic38 _ _ _ Shared03.fact257 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact88 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic38 _ _ _ Shared03.fact240 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact89 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic38 _ _ _ Shared03.fact243 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact90 : ¬(T2Space (sp6)) :=
  propLogic38 _ _ _ Shared03.fact242 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact91 : CompactSpace (sp6) :=
  propLogic37 _ _ _ Shared03.fact105 Shared03.fact233 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact92 : CountablyCompactSpace (sp6) :=
  propLogic37 _ _ _ Shared03.fact115 Shared03.fact234 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact93 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic38 _ _ _ Shared01.fact24 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact94 : LocallyCompactSpace (sp6) :=
  propLogic37 _ _ _ Shared03.fact123 Shared03.fact249 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact95 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic37 _ _ _ Shared03.fact112 Shared03.fact219 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact96 : SequentialSpace (sp6) :=
  propLogic37 _ _ _ Shared03.fact113 Shared03.fact251 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact97 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic41 _ _ _ Shared03.fact118 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact98 : ¬(FirstCountableTopology (sp6)) :=
  propLogic41 _ _ _ Shared03.fact119 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact99 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic38 _ _ _ Shared01.fact40 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact100 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic37 _ _ _ Shared03.fact114 Shared03.fact229 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact101 : T1Space (sp10) :=
  propLogic37 _ _ _ Shared01.fact193 Shared03.fact2 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact102 : TopologyByExample.UniqueSequentialLimitsSpace (sp10) :=
  propLogic37 _ _ _ Shared00.fact156 Shared03.fact9 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact103 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact3 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact104 : ¬(TopologyByExample.KCSquare (sp10)) :=
  propLogic38 _ _ _ Shared03.fact14 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact105 : ¬(T2Space (sp10)) :=
  propLogic38 _ _ _ Shared03.fact10 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact106 : ¬(CompactSpace (sp10)) :=
  propLogic41 _ _ _ Shared01.fact174 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact107 : ¬(CountablyCompactSpace (sp10)) :=
  propLogic41 _ _ _ Shared01.fact185 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact108 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact4 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact109 : LocallyCompactSpace (sp10) :=
  propLogic37 _ _ _ Shared01.fact190 Shared03.fact15 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact110 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic37 _ _ _ Shared01.fact170 Shared03.fact5 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact111 : ¬(SequentialSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact12 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact112 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact13 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact113 : ¬(FirstCountableTopology (sp10)) :=
  propLogic38 _ _ _ Shared03.fact11 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact114 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp10)) :=
  propLogic41 _ _ _ Shared00.fact151 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact115 : ¬(TopologyByExample.CountablyTightSpace (sp10)) :=
  propLogic38 _ _ _ Shared03.fact7 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact116 : T1Space (sp2) :=
  propLogic37 _ _ _ Shared00.fact60 Shared03.fact2 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact117 : TopologyByExample.UniqueSequentialLimitsSpace (sp2) :=
  propLogic37 _ _ _ Shared00.fact61 Shared03.fact9 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact118 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic38 _ _ _ Shared03.fact3 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact119 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic38 _ _ _ Shared03.fact14 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact120 : ¬(T2Space (sp2)) :=
  propLogic38 _ _ _ Shared03.fact10 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact121 : ¬(CompactSpace (sp2)) :=
  propLogic41 _ _ _ Shared00.fact45 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact122 : CountablyCompactSpace (sp2) :=
  propLogic37 _ _ _ Shared00.fact49 Shared03.fact8 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact123 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic38 _ _ _ Shared03.fact4 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact124 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic41 _ _ _ Shared00.fact58 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact125 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic37 _ _ _ Shared00.fact43 Shared03.fact5 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact126 : ¬(SequentialSpace (sp2)) :=
  propLogic38 _ _ _ Shared03.fact12 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact127 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic38 _ _ _ Shared03.fact13 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact128 : ¬(FirstCountableTopology (sp2)) :=
  propLogic38 _ _ _ Shared03.fact11 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact129 : TopologyByExample.SequentiallyDiscreteSpace (sp2) :=
  propLogic37 _ _ _ Shared00.fact59 Shared03.fact0 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact130 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic38 _ _ _ Shared03.fact7 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact131 : T1Space (sp5) :=
  propLogic37 _ _ _ Shared03.fact253 Shared03.fact2 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact132 : TopologyByExample.UniqueSequentialLimitsSpace (sp5) :=
  propLogic37 _ _ _ Shared02.fact106 Shared03.fact9 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact133 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact3 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact134 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic38 _ _ _ Shared03.fact14 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact135 : ¬(T2Space (sp5)) :=
  propLogic38 _ _ _ Shared03.fact10 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact136 : ¬(CompactSpace (sp5)) :=
  propLogic41 _ _ _ Shared03.fact221 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact137 : CountablyCompactSpace (sp5) :=
  propLogic37 _ _ _ Shared03.fact232 Shared03.fact8 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact138 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact4 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact139 : LocallyCompactSpace (sp5) :=
  propLogic37 _ _ _ Shared03.fact247 Shared03.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact140 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic37 _ _ _ Shared03.fact217 Shared03.fact5 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact141 : ¬(SequentialSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact12 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact142 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact13 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact143 : ¬(FirstCountableTopology (sp5)) :=
  propLogic38 _ _ _ Shared03.fact11 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact144 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic41 _ _ _ Shared02.fact104 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact145 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact7 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact146 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
private theorem fact147 : T1Space (sp8) :=
  propLogic61 _ _ _ fact146 Shared00.fact175 («conditional_rule.sum-t1» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact148 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact149 : TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic6 _ _ _ fact148 fact146 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact150 : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact151 : TopologyByExample.UniqueSequentialLimitsSpace (sp8) :=
  propLogic61 _ _ _ fact150 Shared00.fact185 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact152 : TopologyByExample.KCSpace (sp8) :=
  propLogic61 _ _ _ fact149 Shared00.fact165 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact153 : TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ) :=
  propLogic51 _ _ _ fact146 fact148 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact154 : TopologyByExample.KCSquare (sp8) :=
  propLogic61 _ _ _ fact153 Shared00.fact179 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact155 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
private theorem fact156 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ fact155 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact157 : ¬(T2Space (sp8)) :=
  propLogic60 _ _ _ fact156 («conditional_rule.sum-t2» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact158 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ _ fact153 fact156 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact159 : ¬(CompactSpace (sp8)) :=
  propLogic60 _ _ _ fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact160 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
private theorem fact161 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic29 _ _ _ fact160 fact158 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact162 : ¬(CountablyCompactSpace (sp8)) :=
  propLogic60 _ _ _ fact161 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact163 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic59 _ _ _ Shared00.fact161 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact164 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem fact165 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ fact164 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact166 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic20 _ _ _ _ fact148 fact146 fact165 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact167 : ¬(LocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact166 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact168 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic60 _ _ _ fact167 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact169 : TopologyByExample.CoherentSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact170 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic61 _ _ _ fact169 Shared00.fact166 («conditional_rule.sum-coherent» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact171 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic6 _ _ _ fact148 fact146 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact172 : ¬(SequentialSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic44 _ _ _ fact171 fact165 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact173 : ¬(SequentialSpace (sp8)) :=
  propLogic60 _ _ _ fact172 («conditional_rule.sum-sequential» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact174 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic29 _ _ _ fact171 fact165 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact175 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic60 _ _ _ fact174 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact176 : BaireSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
private theorem fact177 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic71 _ _ _ _ _ fact146 fact169 fact176 fact156 (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact178 : ¬(FirstCountableTopology (sp8)) :=
  propLogic60 _ _ _ fact177 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact179 : TopologyByExample.SequentiallyDiscreteSpace (sp8) :=
  propLogic61 _ _ _ fact171 Shared00.fact177 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact180 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic59 _ _ _ Shared00.fact171 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
-- 100000001110001: sum(franklin-compact, sum(plane, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact0, fact1, fact3, fact5, fact7, fact8, fact9, fact10, fact11, fact12, fact14, fact15, fact16, fact17, fact18⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (18177 : Nat).testBit i.val) :=
  Core.mk_realises 18177 (dec_true fact0) (dec_false fact1) (dec_false fact3) (dec_false fact5) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact11) (dec_true fact12) (dec_true fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_true fact18)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18177 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, realises83⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 18177 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact12)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact18))
-- 100000001111101: sum(plane, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) := ⟨Shared01.fact194, Shared01.fact195, fact2, fact4, fact6, Shared01.fact175, Shared01.fact186, fact19, Shared01.fact191, Shared01.fact171, fact13, fact20, fact21, fact22, Shared01.fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (24321 : Nat).testBit i.val) :=
  Core.mk_realises 24321 (dec_true Shared01.fact194) (dec_false Shared01.fact195) (dec_false fact2) (dec_false fact4) (dec_false fact6) (dec_false Shared01.fact175) (dec_false Shared01.fact186) (dec_false fact19) (dec_true Shared01.fact191) (dec_true Shared01.fact171) (dec_true fact13) (dec_true fact20) (dec_true fact21) (dec_false fact22) (dec_true Shared01.fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24321 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)), inferInstance, realises85⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 24321 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact194)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact195)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact175)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact186)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact191)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact171)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.fact181))
-- 100000100110001: sum(coherent-fan, sum(long-ray, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (T1Space ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (CountablyCompactSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SequentialSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact23, fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17985 : Nat).testBit i.val) :=
  Core.mk_realises 17985 (dec_true fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_true fact29) (dec_false fact30) (dec_false fact31) (dec_true fact32) (dec_true fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_true fact37)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17985 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises93⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CoherentFan) ⊕ ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17985 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact32)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact37))
-- 100000100111101: sum(long-ray, coherent-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))) := ⟨fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)) = (fun i ↦ (24129 : Nat).testBit i.val) :=
  Core.mk_realises 24129 (dec_true fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_true fact47) (dec_true fact48) (dec_true fact49) (dec_true fact50) (dec_false fact51) (dec_true fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24129 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)), inferInstance, realises95⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoherentFan)), inferInstance, ?_⟩
    exact Core.mk_realises 24129 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact47)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact48)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact49)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact51)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact52))
-- 100000101110001: sum(franklin-compact, sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (18241 : Nat).testBit i.val) :=
  Core.mk_realises 18241 (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_false fact60) (dec_true fact61) (dec_true fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_true fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18241 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, realises103⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 18241 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact61)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact62)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact67))
-- 100000101111101: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) := ⟨Shared03.fact255, Shared03.fact258, Shared03.fact241, Shared03.fact244, Shared03.fact256, Shared03.fact222, Shared03.fact235, fact68, Shared03.fact250, Shared03.fact220, Shared03.fact252, Shared03.fact238, fact69, fact70, Shared03.fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (24385 : Nat).testBit i.val) :=
  Core.mk_realises 24385 (dec_true Shared03.fact255) (dec_false Shared03.fact258) (dec_false Shared03.fact241) (dec_false Shared03.fact244) (dec_false Shared03.fact256) (dec_false Shared03.fact222) (dec_true Shared03.fact235) (dec_false fact68) (dec_true Shared03.fact250) (dec_true Shared03.fact220) (dec_true Shared03.fact252) (dec_true Shared03.fact238) (dec_true fact69) (dec_false fact70) (dec_true Shared03.fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24385 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, realises105⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 24385 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared03.fact255)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact258)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact241)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared03.fact244)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared03.fact256)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact222)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact235)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact250)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared03.fact220)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact252)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared03.fact238)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact230))
-- 100001100110001: sum(coherent-fan, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (T1Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (CompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18017 : Nat).testBit i.val) :=
  Core.mk_realises 18017 (dec_true fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_true fact77) (dec_false fact78) (dec_false fact79) (dec_true fact80) (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact85)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18017 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises113⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18017 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact75)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact76)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact80)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact85))
-- 100001100111101: coherent-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (T1Space TopologyByExample.CoherentFan) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoherentFan)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CoherentFan)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.CoherentFan)) ∧ (¬(T2Space TopologyByExample.CoherentFan)) ∧ (CompactSpace TopologyByExample.CoherentFan) ∧ (CountablyCompactSpace TopologyByExample.CoherentFan) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.CoherentFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.CoherentFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CoherentFan) ∧ (SequentialSpace TopologyByExample.CoherentFan) ∧ (FrechetUrysohnSpace TopologyByExample.CoherentFan) ∧ (FirstCountableTopology TopologyByExample.CoherentFan) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoherentFan)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.CoherentFan) := ⟨Shared02.fact16, Shared02.fact17, Shared02.fact18, Shared02.fact27, Shared02.fact30, Shared02.fact21, Shared02.fact26, Shared02.fact19, Shared02.fact28, Shared02.fact20, Shared02.fact24, Shared02.fact23, Shared02.fact22, Shared02.fact29, Shared02.fact25⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow (TopologyByExample.CoherentFan) = (fun i ↦ (24161 : Nat).testBit i.val) :=
  Core.mk_realises 24161 (dec_true Shared02.fact16) (dec_false Shared02.fact17) (dec_false Shared02.fact18) (dec_false Shared02.fact27) (dec_false Shared02.fact30) (dec_true Shared02.fact21) (dec_true Shared02.fact26) (dec_false Shared02.fact19) (dec_false Shared02.fact28) (dec_true Shared02.fact20) (dec_true Shared02.fact24) (dec_true Shared02.fact23) (dec_true Shared02.fact22) (dec_false Shared02.fact29) (dec_true Shared02.fact25)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24161 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CoherentFan), inferInstance, realises115⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CoherentFan)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CoherentFan), inferInstance, ?_⟩
    exact Core.mk_realises 24161 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared02.fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared02.fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared02.fact30)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact21)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact28)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared02.fact20)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared02.fact24)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared02.fact23)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared02.fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact29)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared02.fact25))
-- 100001101110001: sum(franklin-compact, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))) := ⟨fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (18273 : Nat).testBit i.val) :=
  Core.mk_realises 18273 (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact91) (dec_true fact92) (dec_false fact93) (dec_true fact94) (dec_true fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_true fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18273 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, realises123⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 18273 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact90)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact91)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact94)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact95)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact100))
-- 100001101111101: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (T1Space (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSquare (CofiniteTopology ℕ))) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (CountablyCompactSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.AnticompactSpace (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℕ)) ∧ (SequentialSpace (CofiniteTopology ℕ)) ∧ (FrechetUrysohnSpace (CofiniteTopology ℕ)) ∧ (FirstCountableTopology (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.CountablyTightSpace (CofiniteTopology ℕ)) := ⟨Shared03.fact254, Shared03.fact257, Shared03.fact240, Shared03.fact243, Shared03.fact242, Shared03.fact233, Shared03.fact234, Shared01.fact24, Shared03.fact249, Shared03.fact219, Shared03.fact251, Shared03.fact237, Shared03.fact236, Shared01.fact40, Shared03.fact229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (24417 : Nat).testBit i.val) :=
  Core.mk_realises 24417 (dec_true Shared03.fact254) (dec_false Shared03.fact257) (dec_false Shared03.fact240) (dec_false Shared03.fact243) (dec_false Shared03.fact242) (dec_true Shared03.fact233) (dec_true Shared03.fact234) (dec_false Shared01.fact24) (dec_true Shared03.fact249) (dec_true Shared03.fact219) (dec_true Shared03.fact251) (dec_true Shared03.fact237) (dec_true Shared03.fact236) (dec_false Shared01.fact40) (dec_true Shared03.fact229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24417 : Nat).testBit i.val) := by
  first
  | exact ⟨(CofiniteTopology ℕ), inferInstance, realises125⟩
  | let smallEquiv := (equivShrink.{0} (CofiniteTopology ℕ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (CofiniteTopology ℕ), inferInstance, ?_⟩
    exact Core.mk_realises 24417 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared03.fact254)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact257)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact240)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared03.fact243)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared03.fact242)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact233)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact234)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact24)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact249)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared03.fact219)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared03.fact251)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared03.fact237)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared03.fact236)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact40)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared03.fact229))
-- 110000001100000: sum(plane, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (771 : Nat).testBit i.val) :=
  Core.mk_realises 771 (dec_true fact101) (dec_true fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_true fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (771 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises134⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 771 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact109)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact115))
-- 110000100100010: sum(novak-space, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (8771 : Nat).testBit i.val) :=
  Core.mk_realises 8771 (dec_true fact116) (dec_true fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_true fact129) (dec_false fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8771 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises141⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 8771 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact116)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact124)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact128)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact130))
-- 110000101100000: sum(long-ray, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (835 : Nat).testBit i.val) :=
  Core.mk_realises 835 (dec_true fact131) (dec_true fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_true fact137) (dec_false fact138) (dec_true fact139) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (835 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises144⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.LongRay) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 835 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact131)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact136)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact139)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact141)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact145))
-- 111100000100010: sum(cocountable-reals, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) := ⟨fact147, fact151, fact152, fact154, fact157, fact159, fact162, fact163, fact168, fact170, fact173, fact175, fact178, fact179, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8719 : Nat).testBit i.val) :=
  Core.mk_realises 8719 (dec_true fact147) (dec_true fact151) (dec_true fact152) (dec_true fact154) (dec_false fact157) (dec_false fact159) (dec_false fact162) (dec_false fact163) (dec_false fact168) (dec_true fact170) (dec_false fact173) (dec_false fact175) (dec_false fact178) (dec_true fact179) (dec_false fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8719 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)), inferInstance, realises173⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8719 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact147)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact151)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact152)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact154)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact159)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact162)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact163)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact168)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact170)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact173)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact175)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact178)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact179)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact180))
end TopologyByExample.Slices.WeakSeparation.Witnesses
