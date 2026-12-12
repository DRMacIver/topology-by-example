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
public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
import TopologyByExample.Spaces.DivisorMetacompactness
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TightNovak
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
import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphInvariance
import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesProperties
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
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)
private noncomputable abbrev sp1 := (TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)
private noncomputable abbrev sp2 := (TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp3 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp4 := (TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)
private noncomputable abbrev sp5 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)
private noncomputable abbrev sp6 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)
private noncomputable abbrev sp7 := (TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp8 := (TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)
private noncomputable abbrev sp9 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)
private noncomputable abbrev sp10 := (WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)
private theorem fact0 : ¬(T1Space (sp7)) :=
  propLogic59 _ _ _ Shared03.fact211 («conditional_rule.sum-t1» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic59 _ _ _ Shared03.fact213 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic59 _ _ _ Shared03.fact202 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic59 _ _ _ Shared03.fact203 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact4 : ¬(T2Space (sp7)) :=
  propLogic60 _ _ _ Shared02.fact53 («conditional_rule.sum-t2» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact5 : ¬(CompactSpace (sp7)) :=
  propLogic60 _ _ _ Shared02.fact60 («conditional_rule.sum-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact6 : ¬(CountablyCompactSpace (sp7)) :=
  propLogic60 _ _ _ Shared02.fact59 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic60 _ _ _ Shared02.fact57 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact8 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic60 _ _ _ Shared02.fact65 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact9 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic59 _ _ _ Shared03.fact191 («conditional_rule.sum-coherent» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact10 : SequentialSpace (sp7) :=
  propLogic61 _ _ _ Shared02.fact61 Shared03.fact208 («conditional_rule.sum-sequential» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact11 : FrechetUrysohnSpace (sp7) :=
  propLogic61 _ _ _ Shared02.fact52 Shared03.fact201 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact12 : ¬(FirstCountableTopology (sp7)) :=
  propLogic60 _ _ _ Shared02.fact63 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic60 _ _ _ Shared02.fact56 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact14 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic61 _ _ _ Shared02.fact62 Shared03.fact197 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact15 : ¬(T1Space (sp9)) :=
  propLogic41 _ _ _ Shared03.fact163 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact16 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp9)) :=
  propLogic41 _ _ _ Shared03.fact169 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact17 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic41 _ _ _ Shared03.fact150 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact18 : ¬(TopologyByExample.KCSquare (sp9)) :=
  propLogic41 _ _ _ Shared03.fact151 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact19 : ¬(T2Space (sp9)) :=
  propLogic38 _ _ _ Shared02.fact53 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact20 : ¬(CompactSpace (sp9)) :=
  propLogic38 _ _ _ Shared02.fact60 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact21 : ¬(CountablyCompactSpace (sp9)) :=
  propLogic38 _ _ _ Shared02.fact59 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact22 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic38 _ _ _ Shared02.fact57 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact23 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic38 _ _ _ Shared02.fact65 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact24 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic37 _ _ _ Shared03.fact137 Shared02.fact58 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact25 : SequentialSpace (sp9) :=
  propLogic37 _ _ _ Shared03.fact157 Shared02.fact61 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact26 : FrechetUrysohnSpace (sp9) :=
  propLogic37 _ _ _ Shared03.fact146 Shared02.fact52 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact27 : ¬(FirstCountableTopology (sp9)) :=
  propLogic38 _ _ _ Shared02.fact63 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact28 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp9)) :=
  propLogic38 _ _ _ Shared02.fact56 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact29 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic37 _ _ _ Shared03.fact141 Shared02.fact62 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.CrossFan)))
private theorem fact30 : Countable TopologyByExample.DivisorTopology := inferInstance
private theorem fact31 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_countablyMetacompactSpace
private theorem fact32 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic9 _ _ fact31 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact33 : ¬(T1Space TopologyByExample.DivisorTopology) :=
  propLogic39 _ _ _ fact30 fact32 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact34 : ¬(T1Space (sp0)) :=
  propLogic38 _ _ _ fact33 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact35 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DivisorTopology) :=
  propLogic9 _ _ fact33 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.DivisorTopology)))
private theorem fact36 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic38 _ _ _ fact35 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact37 : ¬(TopologyByExample.KCSpace TopologyByExample.DivisorTopology) :=
  propLogic5 _ _ fact35 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.DivisorTopology)))
private theorem fact38 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic38 _ _ _ fact37 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact39 : ¬(TopologyByExample.KCSquare TopologyByExample.DivisorTopology) :=
  propLogic9 _ _ fact37 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DivisorTopology)))
private theorem fact40 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic38 _ _ _ fact39 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact41 : SigmaCompactSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact42 : ¬(T2Space TopologyByExample.DivisorTopology) :=
  propLogic52 _ _ _ fact41 fact32 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact43 : ¬(T2Space (sp0)) :=
  propLogic38 _ _ _ fact42 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact44 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_locallyRelativelyCompactSpace
private theorem fact45 : ¬(CompactSpace TopologyByExample.DivisorTopology) :=
  propLogic5 _ _ fact44 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact46 : ¬(CompactSpace (sp0)) :=
  propLogic38 _ _ _ fact45 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact47 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic9 _ _ fact31 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact48 : ¬(CountablyCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact49 : ¬(CountablyCompactSpace (sp0)) :=
  propLogic38 _ _ _ fact48 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact50 : TopologyByExample.AnticompactSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.anticompactSpace
private theorem fact51 : TopologyByExample.AnticompactSpace (sp0) :=
  propLogic37 _ _ _ Shared00.fact39 fact50 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact52 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic41 _ _ _ Shared00.fact58 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact53 : TopologyByExample.CoherentSpace TopologyByExample.DivisorTopology := TopologyByExample.DomainTheorySeedValues.divisorTopology_coherentSpace
private theorem fact54 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic37 _ _ _ Shared00.fact43 fact53 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact55 : ¬(SequentialSpace (sp0)) :=
  propLogic41 _ _ _ Shared00.fact53 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact56 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic41 _ _ _ Shared00.fact54 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact57 : ¬(FirstCountableTopology (sp0)) :=
  propLogic41 _ _ _ Shared00.fact52 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact58 : AlexandrovDiscrete TopologyByExample.DivisorTopology := inferInstance
private theorem fact59 : LocallyPathConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.DivisorTopology)))
private theorem fact60 : ¬(TopologyByExample.FullyT4Space TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_fullyT4Space
private theorem fact61 : ¬(DiscreteTopology TopologyByExample.DivisorTopology) :=
  propLogic5 _ _ fact60 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.DivisorTopology)))
private theorem fact62 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DivisorTopology) :=
  propLogic10 _ _ _ fact59 fact61 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DivisorTopology)))
private theorem fact63 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DivisorTopology) :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.DivisorTopology)))
private theorem fact64 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic38 _ _ _ fact63 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact65 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic41 _ _ _ Shared00.fact48 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DivisorTopology)))
private theorem fact66 : LocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DivisorTopology)))
private theorem fact67 : FirstCountableTopology TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.DivisorTopology)))
private theorem fact68 : FrechetUrysohnSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact67 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DivisorTopology)))
private theorem fact69 : SequentialSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DivisorTopology)))
private theorem fact70 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.DivisorTopology)))
private theorem fact71 : TopologyByExample.CountablyTightSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DivisorTopology)))
private theorem fact72 : T1Space (sp8) :=
  propLogic61 _ _ _ Shared02.fact51 Shared01.fact140 («conditional_rule.sum-t1» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact73 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic59 _ _ _ Shared01.fact142 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact74 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic59 _ _ _ Shared01.fact137 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact75 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic59 _ _ _ Shared01.fact138 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact76 : ¬(T2Space (sp8)) :=
  propLogic60 _ _ _ Shared02.fact53 («conditional_rule.sum-t2» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact77 : ¬(CompactSpace (sp8)) :=
  propLogic60 _ _ _ Shared02.fact60 («conditional_rule.sum-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact78 : ¬(CountablyCompactSpace (sp8)) :=
  propLogic60 _ _ _ Shared02.fact59 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact79 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic60 _ _ _ Shared02.fact57 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact80 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic60 _ _ _ Shared02.fact65 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact81 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic59 _ _ _ Shared01.fact126 («conditional_rule.sum-coherent» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact82 : SequentialSpace (sp8) :=
  propLogic61 _ _ _ Shared02.fact61 Shared01.fact131 («conditional_rule.sum-sequential» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact83 : FrechetUrysohnSpace (sp8) :=
  propLogic61 _ _ _ Shared02.fact52 Shared01.fact130 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact84 : ¬(FirstCountableTopology (sp8)) :=
  propLogic60 _ _ _ Shared02.fact63 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact85 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic60 _ _ _ Shared02.fact56 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact86 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic61 _ _ _ Shared02.fact62 Shared01.fact132 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.MultiFan)))
private theorem fact87 : TotallySeparatedSpace TopologyByExample.DeletedTychonoffPlank := TopologyByExample.DeletedTychonoffPlank.totallySeparatedSpace
private theorem fact88 : T2Space TopologyByExample.DeletedTychonoffPlank :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact89 : T1Space TopologyByExample.DeletedTychonoffPlank :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact90 : T1Space (sp1) :=
  propLogic61 _ _ _ Shared02.fact16 fact89 («conditional_rule.sum-t1» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact91 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic60 _ _ _ Shared02.fact17 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact92 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic60 _ _ _ Shared02.fact18 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact93 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic60 _ _ _ Shared02.fact27 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact94 : ¬(T2Space (sp1)) :=
  propLogic60 _ _ _ Shared02.fact30 («conditional_rule.sum-t2» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact95 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedTychonoffPlank) := TopologyByExample.DeletedTychonoffPlank.not_countablyParacompactSpace
private theorem fact96 : ¬(CountablyCompactSpace TopologyByExample.DeletedTychonoffPlank) :=
  propLogic5 _ _ fact95 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact97 : ¬(CompactSpace TopologyByExample.DeletedTychonoffPlank) :=
  propLogic5 _ _ fact96 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact98 : ¬(CompactSpace (sp1)) :=
  propLogic59 _ _ _ fact97 («conditional_rule.sum-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact99 : ¬(CountablyCompactSpace (sp1)) :=
  propLogic59 _ _ _ fact96 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact100 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic60 _ _ _ Shared02.fact19 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact101 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic60 _ _ _ Shared02.fact28 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact102 : TopologyByExample.KCSpace TopologyByExample.DeletedTychonoffPlank :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact103 : TopologyByExample.CoherentSpace TopologyByExample.DeletedTychonoffPlank :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact104 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic61 _ _ _ Shared02.fact20 fact103 («conditional_rule.sum-coherent» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact105 : ¬(SequentialSpace TopologyByExample.DeletedTychonoffPlank) := TopologyByExample.DeletedTychonoffPlank.not_sequentialSpace
private theorem fact106 : ¬(SequentialSpace (sp1)) :=
  propLogic59 _ _ _ fact105 («conditional_rule.sum-sequential» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact107 : ¬(FrechetUrysohnSpace TopologyByExample.DeletedTychonoffPlank) :=
  propLogic5 _ _ fact105 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact108 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic59 _ _ _ fact107 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact109 : ¬(FirstCountableTopology TopologyByExample.DeletedTychonoffPlank) :=
  propLogic5 _ _ fact107 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact110 : ¬(FirstCountableTopology (sp1)) :=
  propLogic59 _ _ _ fact109 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact111 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic60 _ _ _ Shared02.fact29 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact112 : TopologyByExample.RadialSpace TopologyByExample.DeletedTychonoffPlank := TopologyByExample.OpenProblemSpaceProperties.deletedTychonoffPlank_radial
private theorem fact113 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DeletedTychonoffPlank) :=
  propLogic53 _ _ _ fact112 fact107 (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact114 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic59 _ _ _ fact113 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact115 : T1Space (sp6) :=
  propLogic61 _ _ _ Shared03.fact254 fact89 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact116 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic60 _ _ _ Shared03.fact257 («conditional_rule.sum-unique-sequential-limits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact117 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic60 _ _ _ Shared03.fact240 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact118 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic60 _ _ _ Shared03.fact243 («conditional_rule.sum-kc-square» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact119 : ¬(T2Space (sp6)) :=
  propLogic60 _ _ _ Shared03.fact242 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact120 : ¬(CompactSpace (sp6)) :=
  propLogic59 _ _ _ fact97 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact121 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic59 _ _ _ fact96 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact122 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic60 _ _ _ Shared01.fact24 («conditional_rule.sum-anticompact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact123 : WeaklyLocallyCompactSpace TopologyByExample.DeletedTychonoffPlank := TopologyByExample.DeletedTychonoffPlank.weaklyLocallyCompactSpace
private theorem fact124 : RegularSpace TopologyByExample.DeletedTychonoffPlank :=
  propLogic13 _ _ _ fact88 fact123 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact125 : LocallyCompactSpace TopologyByExample.DeletedTychonoffPlank :=
  propLogic13 _ _ _ fact124 fact123 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact126 : LocallyCompactSpace (sp6) :=
  propLogic61 _ _ _ Shared03.fact249 fact125 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact127 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic61 _ _ _ Shared03.fact219 fact103 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact128 : ¬(SequentialSpace (sp6)) :=
  propLogic59 _ _ _ fact105 («conditional_rule.sum-sequential» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact129 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic59 _ _ _ fact107 («conditional_rule.sum-frechet-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact130 : ¬(FirstCountableTopology (sp6)) :=
  propLogic59 _ _ _ fact109 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact131 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic60 _ _ _ Shared01.fact40 («conditional_rule.sum-sequentially-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact132 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic59 _ _ _ fact113 («conditional_rule.sum-countable-tightness» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact133 : T1Space (sp2) :=
  propLogic61 _ _ _ Shared02.fact51 Shared03.fact45 («conditional_rule.sum-t1» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact134 : TopologyByExample.UniqueSequentialLimitsSpace (sp2) :=
  propLogic61 _ _ _ Shared02.fact50 Shared03.fact54 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact135 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic59 _ _ _ Shared03.fact49 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact136 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic59 _ _ _ Shared03.fact50 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact137 : ¬(T2Space (sp2)) :=
  propLogic60 _ _ _ Shared02.fact53 («conditional_rule.sum-t2» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact138 : ¬(CompactSpace (sp2)) :=
  propLogic60 _ _ _ Shared02.fact60 («conditional_rule.sum-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact139 : ¬(CountablyCompactSpace (sp2)) :=
  propLogic60 _ _ _ Shared02.fact59 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact140 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic60 _ _ _ Shared02.fact57 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact141 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic60 _ _ _ Shared02.fact65 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact142 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic59 _ _ _ Shared03.fact38 («conditional_rule.sum-coherent» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact143 : ¬(SequentialSpace (sp2)) :=
  propLogic59 _ _ _ Shared03.fact47 («conditional_rule.sum-sequential» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact144 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic59 _ _ _ Shared03.fact48 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact145 : ¬(FirstCountableTopology (sp2)) :=
  propLogic60 _ _ _ Shared02.fact63 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact146 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic60 _ _ _ Shared02.fact56 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact147 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic59 _ _ _ Shared03.fact43 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact148 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact149 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
private theorem fact150 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
private theorem fact151 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
private theorem fact152 : T1Space (sp3) :=
  propLogic37 _ _ _ fact151 Shared03.fact45 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact153 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
private theorem fact154 : TopologyByExample.UniqueSequentialLimitsSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (WithDiscreteTopology ℝ)))
private theorem fact155 : TopologyByExample.UniqueSequentialLimitsSpace (sp3) :=
  propLogic37 _ _ _ fact154 Shared03.fact54 («conditional_rule.sum-unique-sequential-limits» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact156 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic38 _ _ _ Shared03.fact49 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact157 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic38 _ _ _ Shared03.fact50 («conditional_rule.sum-kc-square» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact158 : ¬(T2Space (sp3)) :=
  propLogic38 _ _ _ Shared03.fact53 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact159 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h297 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h297
  have h298 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h297
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h298
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h297
    let h_infinite := h298
    exact (Infinite.not_finite))
private theorem fact160 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic55 _ _ _ fact148 fact159 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact161 : ¬(CompactSpace (sp3)) :=
  propLogic41 _ _ _ fact160 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact162 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
private theorem fact163 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic44 _ _ _ fact162 fact160 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
private theorem fact164 : ¬(CountablyCompactSpace (sp3)) :=
  propLogic41 _ _ _ fact163 («conditional_rule.sum-countably-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact165 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic38 _ _ _ Shared03.fact39 («conditional_rule.sum-anticompact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact166 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
private theorem fact167 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact166 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
private theorem fact168 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact167 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithDiscreteTopology ℝ)))
private theorem fact169 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
private theorem fact170 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic13 _ _ _ fact168 fact169 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
private theorem fact171 : LocallyCompactSpace (sp3) :=
  propLogic37 _ _ _ fact170 Shared03.fact51 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact172 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic38 _ _ _ Shared03.fact38 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact173 : ¬(SequentialSpace (sp3)) :=
  propLogic38 _ _ _ Shared03.fact47 («conditional_rule.sum-sequential» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact174 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic38 _ _ _ Shared03.fact48 («conditional_rule.sum-frechet-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact175 : ¬(FirstCountableTopology (sp3)) :=
  propLogic38 _ _ _ Shared03.fact46 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact176 : ExtremallyDisconnected (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (WithDiscreteTopology ℝ)))
private theorem fact177 : TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ _ fact176 fact150 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (WithDiscreteTopology ℝ)))
private theorem fact178 : TopologyByExample.SequentiallyDiscreteSpace (sp3) :=
  propLogic37 _ _ _ fact177 Shared03.fact52 («conditional_rule.sum-sequentially-discrete» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact179 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic38 _ _ _ Shared03.fact43 («conditional_rule.sum-countable-tightness» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact180 : T1Space (sp5) :=
  propLogic37 _ _ _ fact151 Shared03.fact2 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact181 : TopologyByExample.UniqueSequentialLimitsSpace (sp5) :=
  propLogic37 _ _ _ fact154 Shared03.fact9 («conditional_rule.sum-unique-sequential-limits» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact182 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact3 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact183 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic38 _ _ _ Shared03.fact14 («conditional_rule.sum-kc-square» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact184 : ¬(T2Space (sp5)) :=
  propLogic38 _ _ _ Shared03.fact10 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact185 : ¬(CompactSpace (sp5)) :=
  propLogic41 _ _ _ fact160 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact186 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic41 _ _ _ fact163 («conditional_rule.sum-countably-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact187 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact4 («conditional_rule.sum-anticompact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact188 : LocallyCompactSpace (sp5) :=
  propLogic37 _ _ _ fact170 Shared03.fact15 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact189 : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
private theorem fact190 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic37 _ _ _ fact189 Shared03.fact5 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact191 : ¬(SequentialSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact12 («conditional_rule.sum-sequential» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact192 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact13 («conditional_rule.sum-frechet-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact193 : ¬(FirstCountableTopology (sp5)) :=
  propLogic38 _ _ _ Shared03.fact11 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact194 : TopologyByExample.SequentiallyDiscreteSpace (sp5) :=
  propLogic37 _ _ _ fact177 Shared03.fact0 («conditional_rule.sum-sequentially-discrete» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact195 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic38 _ _ _ Shared03.fact7 («conditional_rule.sum-countable-tightness» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CoWeakPPointDeletion)))
private theorem fact196 : T1Space (sp4) :=
  propLogic61 _ _ _ Shared02.fact51 Shared01.fact211 («conditional_rule.sum-t1» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact197 : TopologyByExample.UniqueSequentialLimitsSpace (sp4) :=
  propLogic61 _ _ _ Shared02.fact50 Shared01.fact214 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact198 : TopologyByExample.KCSpace (sp4) :=
  propLogic61 _ _ _ Shared02.fact49 Shared01.fact209 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact199 : TopologyByExample.KCSquare (sp4) :=
  propLogic61 _ _ _ Shared02.fact48 Shared01.fact210 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact200 : ¬(T2Space (sp4)) :=
  propLogic60 _ _ _ Shared02.fact53 («conditional_rule.sum-t2» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact201 : ¬(CompactSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact60 («conditional_rule.sum-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact202 : ¬(CountablyCompactSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact59 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact203 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact57 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact204 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact65 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact205 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic61 _ _ _ Shared02.fact58 Shared01.fact197 («conditional_rule.sum-coherent» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact206 : ¬(SequentialSpace (sp4)) :=
  propLogic59 _ _ _ Shared01.fact205 («conditional_rule.sum-sequential» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact207 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic59 _ _ _ Shared01.fact206 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact208 : ¬(FirstCountableTopology (sp4)) :=
  propLogic60 _ _ _ Shared02.fact63 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact209 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact56 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact210 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic61 _ _ _ Shared02.fact62 Shared01.fact200 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CrossFan)) (Y := (TopologyByExample.TightNovak.Space)))
private theorem fact211 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DeletedTychonoffPlank :=
  propLogic1 _ _ fact102 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact212 : TopologyByExample.KCSquare TopologyByExample.DeletedTychonoffPlank :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact213 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedTychonoffPlank) := TopologyByExample.DeletedTychonoffPlank.not_sequentiallyDiscreteSpace
private theorem fact214 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.DeletedTychonoffPlank) :=
  propLogic11 _ _ _ fact89 fact213 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.DeletedTychonoffPlank)))
private theorem fact215 : T1Space (sp10) :=
  propLogic37 _ _ _ fact151 Shared00.fact175 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact216 : TopologyByExample.UniqueSequentialLimitsSpace (sp10) :=
  propLogic37 _ _ _ fact154 Shared00.fact185 («conditional_rule.sum-unique-sequential-limits» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact217 : TopologyByExample.KCSpace (sp10) :=
  propLogic37 _ _ _ fact153 Shared00.fact165 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact218 : TopologyByExample.KCSquare (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (WithDiscreteTopology ℝ)))
private theorem fact219 : TopologyByExample.KCSquare (sp10) :=
  propLogic37 _ _ _ fact218 Shared00.fact179 («conditional_rule.sum-kc-square» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact220 : T2Space (sp10) :=
  propLogic37 _ _ _ fact150 Shared00.fact164 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact221 : ¬(CompactSpace (sp10)) :=
  propLogic41 _ _ _ fact160 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact222 : ¬(CountablyCompactSpace (sp10)) :=
  propLogic41 _ _ _ fact163 («conditional_rule.sum-countably-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact223 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic38 _ _ _ Shared00.fact161 («conditional_rule.sum-anticompact» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact224 : LocallyCompactSpace (sp10) :=
  propLogic37 _ _ _ fact170 Shared00.fact182 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact225 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic37 _ _ _ fact189 Shared00.fact166 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact226 : ¬(SequentialSpace (sp10)) :=
  propLogic38 _ _ _ Shared00.fact184 («conditional_rule.sum-sequential» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact227 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic38 _ _ _ Shared00.fact178 («conditional_rule.sum-frechet-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact228 : ¬(FirstCountableTopology (sp10)) :=
  propLogic38 _ _ _ Shared00.fact176 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact229 : TopologyByExample.SequentiallyDiscreteSpace (sp10) :=
  propLogic37 _ _ _ fact177 Shared00.fact177 («conditional_rule.sum-sequentially-discrete» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact230 : ¬(TopologyByExample.CountablyTightSpace (sp10)) :=
  propLogic38 _ _ _ Shared00.fact171 («conditional_rule.sum-countable-tightness» (X := (WithDiscreteTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact231 : TopologyByExample.PSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (WithDiscreteTopology ℝ)))
private theorem fact232 : TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ) :=
  propLogic13 _ _ _ fact231 fact151 (fun _ _ ↦ «conditional_rule.p-space-t1-implies-anticompact» (X := (WithDiscreteTopology ℝ)))
private theorem fact233 : TopologyByExample.CWComplexSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (WithDiscreteTopology ℝ)))
private theorem fact234 : SequentialSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (WithDiscreteTopology ℝ)))
private theorem fact235 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
private theorem fact236 : FrechetUrysohnSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact235 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (WithDiscreteTopology ℝ)))
private theorem fact237 : TopologyByExample.CountablyTightSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact234 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (WithDiscreteTopology ℝ)))
-- 000000000011001: sum(cross-fan, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (19456 : Nat).testBit i.val) :=
  Core.mk_realises 19456 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_true fact10) (dec_true fact11) (dec_false fact12) (dec_false fact13) (dec_true fact14)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19456 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, realises3⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, ?_⟩
    exact Core.mk_realises 19456 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact10)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact14))
-- 000000000111001: sum(odd-even, cross-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan))) ∧ (FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan))) := ⟨fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)) = (fun i ↦ (19968 : Nat).testBit i.val) :=
  Core.mk_realises 19968 (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_true fact24) (dec_true fact25) (dec_true fact26) (dec_false fact27) (dec_false fact28) (dec_true fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19968 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)), inferInstance, realises8⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.CrossFan)), inferInstance, ?_⟩
    exact Core.mk_realises 19968 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact23)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact25)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact29))
-- 000000010100000: sum(novak-space, divisor-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)))) := ⟨fact34, fact36, fact38, fact40, fact43, fact46, fact49, fact51, fact52, fact54, fact55, fact56, fact57, fact64, fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)) = (fun i ↦ (640 : Nat).testBit i.val) :=
  Core.mk_realises 640 (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact43) (dec_false fact46) (dec_false fact49) (dec_true fact51) (dec_false fact52) (dec_true fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact64) (dec_false fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (640 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)), inferInstance, realises20⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DivisorTopology)), inferInstance, ?_⟩
    exact Core.mk_realises 640 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact65))
-- 000000011111101: divisor-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(T1Space TopologyByExample.DivisorTopology)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DivisorTopology)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.DivisorTopology)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.DivisorTopology)) ∧ (¬(T2Space TopologyByExample.DivisorTopology)) ∧ (¬(CompactSpace TopologyByExample.DivisorTopology)) ∧ (¬(CountablyCompactSpace TopologyByExample.DivisorTopology)) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.DivisorTopology) ∧ (LocallyCompactSpace TopologyByExample.DivisorTopology) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DivisorTopology) ∧ (SequentialSpace TopologyByExample.DivisorTopology) ∧ (FrechetUrysohnSpace TopologyByExample.DivisorTopology) ∧ (FirstCountableTopology TopologyByExample.DivisorTopology) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DivisorTopology)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.DivisorTopology) := ⟨fact33, fact35, fact37, fact39, fact42, fact45, fact48, fact50, fact66, fact53, fact69, fact68, fact67, fact63, fact71⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (TopologyByExample.DivisorTopology) = (fun i ↦ (24448 : Nat).testBit i.val) :=
  Core.mk_realises 24448 (dec_false fact33) (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_false fact42) (dec_false fact45) (dec_false fact48) (dec_true fact50) (dec_true fact66) (dec_true fact53) (dec_true fact69) (dec_true fact68) (dec_true fact67) (dec_false fact63) (dec_true fact71)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24448 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DivisorTopology), inferInstance, realises22⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DivisorTopology)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DivisorTopology), inferInstance, ?_⟩
    exact Core.mk_realises 24448 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact50)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact53)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact69)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact68)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact63)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact71))
-- 100000000011001: sum(cross-fan, multi-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan))) := ⟨fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)) = (fun i ↦ (19457 : Nat).testBit i.val) :=
  Core.mk_realises 19457 (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true fact82) (dec_true fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (19457 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)), inferInstance, realises69⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.MultiFan)), inferInstance, ?_⟩
    exact Core.mk_realises 19457 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact82)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact86))
-- 100000000100000: sum(coherent-fan, deleted-tychonoff-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (T1Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(T2Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(CompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (¬(SequentialSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) := ⟨fact90, fact91, fact92, fact93, fact94, fact98, fact99, fact100, fact101, fact104, fact106, fact108, fact110, fact111, fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)) = (fun i ↦ (513 : Nat).testBit i.val) :=
  Core.mk_realises 513 (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true fact104) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact111) (dec_false fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (513 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)), inferInstance, realises71⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.DeletedTychonoffPlank)), inferInstance, ?_⟩
    exact Core.mk_realises 513 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact114))
-- 100000001100000: sum(cofinite-naturals, deleted-tychonoff-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.KCSquare ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.AnticompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank))) ∧ (¬(SequentialSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(FrechetUrysohnSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)))) := ⟨fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact126, fact127, fact128, fact129, fact130, fact131, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)) = (fun i ↦ (769 : Nat).testBit i.val) :=
  Core.mk_realises 769 (dec_true fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact126) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (769 : Nat).testBit i.val) := by
  first
  | exact ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)), inferInstance, realises81⟩
  | let smallEquiv := (equivShrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DeletedTychonoffPlank)), inferInstance, ?_⟩
    exact Core.mk_realises 769 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact126)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact132))
-- 110000000000000: sum(cross-fan, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (3 : Nat).testBit i.val) :=
  Core.mk_realises 3 (dec_true fact133) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (3 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises126⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 3 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact133)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact141)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact147))
-- 110000001000010: sum(discrete-reals, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CountablyTightSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact152, fact155, fact156, fact157, fact158, fact161, fact164, fact165, fact171, fact172, fact173, fact174, fact175, fact178, fact179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (8451 : Nat).testBit i.val) :=
  Core.mk_realises 8451 (dec_true fact152) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact161) (dec_false fact164) (dec_false fact165) (dec_true fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_true fact178) (dec_false fact179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8451 : Nat).testBit i.val) := by
  first
  | exact ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises133⟩
  | let smallEquiv := (equivShrink.{0} ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 8451 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact152)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact155)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact156)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact161)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact164)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact165)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact171)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact172)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact173)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact174)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact175)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact178)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact179))
-- 110000001100010: sum(discrete-reals, co-weak-p-point-deletion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.KCSquare ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(CountablyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(TopologyByExample.AnticompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(SequentialSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FrechetUrysohnSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))) ∧ (¬(TopologyByExample.CountablyTightSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)))) := ⟨fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact190, fact191, fact192, fact193, fact194, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)) = (fun i ↦ (8963 : Nat).testBit i.val) :=
  Core.mk_realises 8963 (dec_true fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_true fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_false fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8963 : Nat).testBit i.val) := by
  first
  | exact ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, realises135⟩
  | let smallEquiv := (equivShrink.{0} ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CoWeakPPointDeletion)), inferInstance, ?_⟩
    exact Core.mk_realises 8963 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact180)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact181)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact182)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact183)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact184)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact185)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact186)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact187)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact188)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact190)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact191)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact192)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact193)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact194)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact195))
-- 111100000100001: sum(cross-fan, tight-novak)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (T1Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(T2Space ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space))) ∧ (¬(SequentialSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space))) := ⟨fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)) = (fun i ↦ (16911 : Nat).testBit i.val) :=
  Core.mk_realises 16911 (dec_true fact196) (dec_true fact197) (dec_true fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16911 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, realises172⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CrossFan) ⊕ (TopologyByExample.TightNovak.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 16911 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact196)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact197)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact198)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact199)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact200)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact201)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact202)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact203)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact204)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact205)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact206)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact207)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact208)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact209)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact210))
-- 111110001100000: deleted-tychonoff-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (T1Space TopologyByExample.DeletedTychonoffPlank) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DeletedTychonoffPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.DeletedTychonoffPlank) ∧ (TopologyByExample.KCSquare TopologyByExample.DeletedTychonoffPlank) ∧ (T2Space TopologyByExample.DeletedTychonoffPlank) ∧ (¬(CompactSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(CountablyCompactSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (LocallyCompactSpace TopologyByExample.DeletedTychonoffPlank) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DeletedTychonoffPlank) ∧ (¬(SequentialSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedTychonoffPlank)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.DeletedTychonoffPlank)) := ⟨fact89, fact211, fact102, fact212, fact88, fact97, fact96, fact214, fact125, fact103, fact105, fact107, fact109, fact213, fact113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow (TopologyByExample.DeletedTychonoffPlank) = (fun i ↦ (799 : Nat).testBit i.val) :=
  Core.mk_realises 799 (dec_true fact89) (dec_true fact211) (dec_true fact102) (dec_true fact212) (dec_true fact88) (dec_false fact97) (dec_false fact96) (dec_false fact214) (dec_true fact125) (dec_true fact103) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact213) (dec_false fact113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (799 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DeletedTychonoffPlank), inferInstance, realises191⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DeletedTychonoffPlank)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DeletedTychonoffPlank), inferInstance, ?_⟩
    exact Core.mk_realises 799 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact89)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact211)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact212)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact214)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact125)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact213)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact113))
-- 111110001100010: sum(discrete-reals, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (T1Space ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (T2Space ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CountablyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)))) := ⟨fact215, fact216, fact217, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8991 : Nat).testBit i.val) :=
  Core.mk_realises 8991 (dec_true fact215) (dec_true fact216) (dec_true fact217) (dec_true fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_true fact229) (dec_false fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8991 : Nat).testBit i.val) := by
  first
  | exact ⟨((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)), inferInstance, realises192⟩
  | let smallEquiv := (equivShrink.{0} ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((WithDiscreteTopology ℝ) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8991 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact215)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact216)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact217)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact219)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact220)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact221)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact222)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact223)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact224)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact225)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact226)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact227)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact228)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact229)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact230))
-- 111110011111111: discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness198 : (T1Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSquare (WithDiscreteTopology ℝ)) ∧ (T2Space (WithDiscreteTopology ℝ)) ∧ (¬(CompactSpace (WithDiscreteTopology ℝ))) ∧ (¬(CountablyCompactSpace (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ)) ∧ (LocallyCompactSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ)) ∧ (SequentialSpace (WithDiscreteTopology ℝ)) ∧ (FrechetUrysohnSpace (WithDiscreteTopology ℝ)) ∧ (FirstCountableTopology (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CountablyTightSpace (WithDiscreteTopology ℝ)) := ⟨fact151, fact154, fact153, fact218, fact150, fact160, fact163, fact232, fact170, fact189, fact234, fact236, fact235, fact177, fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises198 : Core.studyRow (WithDiscreteTopology ℝ) = (fun i ↦ (32671 : Nat).testBit i.val) :=
  Core.mk_realises 32671 (dec_true fact151) (dec_true fact154) (dec_true fact153) (dec_true fact218) (dec_true fact150) (dec_false fact160) (dec_false fact163) (dec_true fact232) (dec_true fact170) (dec_true fact189) (dec_true fact234) (dec_true fact236) (dec_true fact235) (dec_true fact177) (dec_true fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (32671 : Nat).testBit i.val) := by
  first
  | exact ⟨(WithDiscreteTopology ℝ), inferInstance, realises198⟩
  | let smallEquiv := (equivShrink.{0} (WithDiscreteTopology ℝ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (WithDiscreteTopology ℝ), inferInstance, ?_⟩
    exact Core.mk_realises 32671 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact151)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact154)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact153)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact218)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact160)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact163)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr fact232)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact170)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact189)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact234)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact236)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact235)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact177)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact237))
end TopologyByExample.Slices.WeakSeparation.Witnesses
