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
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart01
import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OddEven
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
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev sp0 := (OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))
private noncomputable abbrev sp1 := (TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp2 := (TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev sp3 := (TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp4 := (OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier)
private noncomputable abbrev sp5 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp6 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp7 := (TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp8 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp9 := (TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)
private noncomputable abbrev sp10 := (TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)
private theorem fact0 : ¬(T1Space (sp6)) :=
  propLogic26 _ _ _ Shared02.fact158 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact164 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic24 _ _ _ Shared01.fact36 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic24 _ _ _ Shared01.fact37 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact4 : ¬(T2Space (sp6)) :=
  propLogic24 _ _ _ Shared01.fact40 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact5 : ¬(CompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact126 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact6 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact133 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic24 _ _ _ Shared01.fact26 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact8 : LocallyCompactSpace (sp6) :=
  propLogic25 _ _ _ Shared02.fact151 Shared01.fact38 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact9 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic24 _ _ _ Shared01.fact25 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact10 : ¬(SequentialSpace (sp6)) :=
  propLogic24 _ _ _ Shared01.fact34 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact11 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic24 _ _ _ Shared01.fact35 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact12 : ¬(FirstCountableTopology (sp6)) :=
  propLogic24 _ _ _ Shared01.fact33 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact157 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact14 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic24 _ _ _ Shared01.fact30 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact15 : ¬(T1Space (sp8)) :=
  propLogic26 _ _ _ Shared02.fact158 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact16 : ¬(T1Space (sp2)) :=
  propLogic24 _ _ _ fact15 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact17 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic26 _ _ _ Shared02.fact164 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact18 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic24 _ _ _ fact17 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact19 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic26 _ _ _ Shared02.fact144 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact20 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic24 _ _ _ fact19 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact21 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic26 _ _ _ Shared02.fact145 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact22 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic24 _ _ _ fact21 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact23 : ¬(T2Space (sp8)) :=
  propLogic26 _ _ _ Shared02.fact163 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact24 : ¬(T2Space (sp2)) :=
  propLogic24 _ _ _ fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact25 : ¬(CompactSpace (sp8)) :=
  propLogic26 _ _ _ Shared02.fact126 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact26 : ¬(CompactSpace (sp2)) :=
  propLogic24 _ _ _ fact25 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact27 : ¬(CountablyCompactSpace (sp8)) :=
  propLogic26 _ _ _ Shared02.fact133 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact28 : ¬(CountablyCompactSpace (sp2)) :=
  propLogic24 _ _ _ fact27 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact29 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic24 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact30 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic24 _ _ _ fact29 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact31 : LocallyCompactSpace (sp8) :=
  propLogic25 _ _ _ Shared02.fact151 Shared03.fact214 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact32 : LocallyCompactSpace (sp2) :=
  propLogic25 _ _ _ Shared00.fact191 fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact33 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact34 : SequentialSpace (sp8) :=
  propLogic25 _ _ _ Shared02.fact152 Shared03.fact178 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact35 : SequentialSpace (sp2) :=
  propLogic25 _ _ _ Shared02.fact245 fact34 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact36 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic24 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact37 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic24 _ _ _ fact36 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact38 : ¬(FirstCountableTopology (sp8)) :=
  propLogic24 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact39 : ¬(FirstCountableTopology (sp2)) :=
  propLogic24 _ _ _ fact38 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact40 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic24 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact41 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic24 _ _ _ fact40 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact42 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic25 _ _ _ Shared02.fact129 Shared03.fact179 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact43 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic25 _ _ _ Shared02.fact232 fact42 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (sp8)))
private theorem fact44 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic25 _ _ _ Shared02.fact123 Shared03.fact174 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact45 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
private theorem fact46 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact47 : T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic25 _ _ _ Shared02.fact247 fact46 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact48 : T1Space (sp0) :=
  propLogic25 _ _ _ Shared03.fact96 fact47 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))
private theorem fact49 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic26 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact50 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic24 _ _ _ fact49 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))
private theorem fact51 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic26 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact52 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic24 _ _ _ fact51 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))
private theorem fact53 : ¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic26 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact54 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic24 _ _ _ fact53 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))
private theorem fact55 : ¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic26 _ _ _ Shared02.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact56 : ¬(T2Space (sp0)) :=
  propLogic24 _ _ _ fact55 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))
private theorem fact57 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
private theorem fact58 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact59 : ¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic24 _ _ _ fact58 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact60 : ¬(CompactSpace (sp0)) :=
  propLogic24 _ _ _ fact59 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))
private theorem fact61 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
private theorem fact62 : CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic25 _ _ _ Shared02.fact235 fact61 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact63 : CountablyCompactSpace (sp0) :=
  propLogic25 _ _ _ Shared03.fact73 fact62 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))
private theorem fact64 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact68 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))
private theorem fact65 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
private theorem fact66 : ¬(LocallyCompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact67 : ¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic24 _ _ _ fact66 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact68 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic24 _ _ _ fact67 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))
private theorem fact69 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic26 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact70 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic24 _ _ _ fact69 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))
private theorem fact71 : ¬(SequentialSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact79 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))
private theorem fact72 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact80 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))
private theorem fact73 : ¬(FirstCountableTopology (sp0)) :=
  propLogic26 _ _ _ Shared03.fact78 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))
private theorem fact74 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact95 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))
private theorem fact75 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact72 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))
private theorem fact76 : T1Space (sp1) :=
  propLogic69 _ _ _ fact46 Shared01.fact237 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact77 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic71 _ _ _ Shared01.fact239 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact78 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic71 _ _ _ Shared01.fact225 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact79 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic71 _ _ _ Shared01.fact228 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact80 : ¬(T2Space (sp1)) :=
  propLogic71 _ _ _ Shared01.fact238 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact81 : ¬(CompactSpace (sp1)) :=
  propLogic70 _ _ _ fact58 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact82 : CountablyCompactSpace (sp1) :=
  propLogic69 _ _ _ fact61 Shared01.fact221 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact83 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic71 _ _ _ Shared01.fact207 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact84 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic70 _ _ _ fact66 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact85 : TopologyByExample.KCSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact86 : TopologyByExample.CoherentSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact87 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic69 _ _ _ fact86 Shared01.fact213 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact88 : ¬(SeqCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_seqCompactSpace
private theorem fact89 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic23 _ _ _ fact61 fact88 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact90 : ¬(SequentialSpace (sp1)) :=
  propLogic70 _ _ _ fact89 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact91 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact89 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact92 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic70 _ _ _ fact91 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact93 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact91 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact94 : ¬(FirstCountableTopology (sp1)) :=
  propLogic70 _ _ _ fact93 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact95 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic71 _ _ _ Shared01.fact234 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact96 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic71 _ _ _ Shared01.fact218 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact97 : T2Space TopologyByExample.MisraE0 := inferInstance
private theorem fact98 : T1Space TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact99 : T1Space (sp5) :=
  propLogic25 _ _ _ fact98 Shared01.fact32 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact100 : TopologyByExample.KCSpace TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraE0)))
private theorem fact101 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MisraE0 :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.MisraE0)))
private theorem fact102 : TopologyByExample.UniqueSequentialLimitsSpace (sp5) :=
  propLogic25 _ _ _ fact101 Shared01.fact41 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact103 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact36 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact104 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic24 _ _ _ Shared01.fact37 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact105 : ¬(T2Space (sp5)) :=
  propLogic24 _ _ _ Shared01.fact40 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact106 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_countablyParacompactSpace
private theorem fact107 : ¬(CountablyCompactSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact106 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
private theorem fact108 : ¬(CompactSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact109 : ¬(CompactSpace (sp5)) :=
  propLogic26 _ _ _ fact108 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact110 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic26 _ _ _ fact107 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact111 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact26 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact112 : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := inferInstance
private theorem fact113 : T0Space TopologyByExample.MisraE0 :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact114 : ¬(T25Space TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_t25Space
private theorem fact115 : ¬(RegularSpace TopologyByExample.MisraE0) :=
  propLogic8 _ _ _ fact113 fact114 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MisraE0)))
private theorem fact116 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic38 _ _ _ fact97 fact115 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MisraE0)))
private theorem fact117 : ¬(LocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact116 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact118 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic26 _ _ _ fact117 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact119 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact120 : ¬(SequentialSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact34 («conditional_rule.sum-sequential» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact121 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact35 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact122 : ¬(FirstCountableTopology (sp5)) :=
  propLogic24 _ _ _ Shared01.fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact123 : TopologyByExample.PSpace TopologyByExample.MisraE0 := inferInstance
private theorem fact124 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MisraE0 :=
  propLogic22 _ _ _ fact123 fact98 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact125 : TopologyByExample.SequentiallyDiscreteSpace (sp5) :=
  propLogic25 _ _ _ fact124 Shared01.fact39 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact126 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic24 _ _ _ Shared01.fact30 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact127 : T1Space (sp3) :=
  propLogic25 _ _ _ fact46 Shared01.fact32 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact128 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic4 _ _ fact85 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact129 : TopologyByExample.UniqueSequentialLimitsSpace (sp3) :=
  propLogic25 _ _ _ fact128 Shared01.fact41 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact130 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact36 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact131 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic24 _ _ _ Shared01.fact37 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact132 : ¬(T2Space (sp3)) :=
  propLogic24 _ _ _ Shared01.fact40 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact133 : ¬(CompactSpace (sp3)) :=
  propLogic26 _ _ _ fact58 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact134 : CountablyCompactSpace (sp3) :=
  propLogic25 _ _ _ fact61 Shared01.fact31 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact135 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact26 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact136 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic26 _ _ _ fact66 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact137 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact138 : ¬(SequentialSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact34 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact139 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact35 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact140 : ¬(FirstCountableTopology (sp3)) :=
  propLogic24 _ _ _ Shared01.fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact141 : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.extremallyDisconnected
private theorem fact142 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic22 _ _ _ fact141 fact45 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact143 : TopologyByExample.SequentiallyDiscreteSpace (sp3) :=
  propLogic25 _ _ _ fact142 Shared01.fact39 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact144 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic24 _ _ _ Shared01.fact30 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact145 : T1Space (sp7) :=
  propLogic25 _ _ _ fact98 Shared03.fact96 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact146 : TopologyByExample.UniqueSequentialLimitsSpace (sp7) :=
  propLogic25 _ _ _ fact101 Shared03.fact97 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MisraE0)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact147 : TopologyByExample.KCSpace (sp7) :=
  propLogic25 _ _ _ fact100 Shared03.fact82 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact148 : TopologyByExample.KCSquare TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.MisraE0)))
private theorem fact149 : TopologyByExample.KCSquare (sp7) :=
  propLogic25 _ _ _ fact148 Shared03.fact85 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MisraE0)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact150 : T2Space (sp7) :=
  propLogic25 _ _ _ fact97 Shared03.fact84 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact151 : ¬(CompactSpace (sp7)) :=
  propLogic26 _ _ _ fact108 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact152 : ¬(CountablyCompactSpace (sp7)) :=
  propLogic26 _ _ _ fact107 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MisraE0)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact153 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact68 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MisraE0)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact154 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic26 _ _ _ fact117 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact155 : TopologyByExample.CoherentSpace TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact156 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic25 _ _ _ fact155 Shared03.fact71 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact157 : ¬(SequentialSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact79 («conditional_rule.sum-sequential» (X := (TopologyByExample.MisraE0)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact158 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact80 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MisraE0)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact159 : ¬(FirstCountableTopology (sp7)) :=
  propLogic24 _ _ _ Shared03.fact78 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact160 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact95 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MisraE0)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact161 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact72 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MisraE0)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact162 : T1Space (sp10) :=
  propLogic31 _ _ _ fact98 Shared00.fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact163 : TopologyByExample.UniqueSequentialLimitsSpace (sp10) :=
  propLogic31 _ _ _ fact101 Shared00.fact98 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact164 : TopologyByExample.KCSpace (sp10) :=
  propLogic31 _ _ _ fact100 Shared00.fact78 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact165 : TopologyByExample.KCSquare (sp10) :=
  propLogic31 _ _ _ fact148 Shared00.fact92 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact166 : T2Space (sp10) :=
  propLogic31 _ _ _ fact97 Shared00.fact77 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact167 : ¬(CompactSpace (sp10)) :=
  propLogic30 _ _ _ fact108 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact168 : ¬(CountablyCompactSpace (sp10)) :=
  propLogic30 _ _ _ fact107 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact169 : ¬(TopologyByExample.AnticompactSpace (sp10)) :=
  propLogic29 _ _ _ Shared00.fact74 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact170 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic30 _ _ _ fact117 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact171 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic31 _ _ _ fact155 Shared00.fact79 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact172 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MisraE0) :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
private theorem fact173 : ¬(DiscreteTopology TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact172 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MisraE0)))
private theorem fact174 : ¬(SequentialSpace TopologyByExample.MisraE0) :=
  propLogic42 _ _ _ fact124 fact173 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact175 : ¬(SequentialSpace (sp10)) :=
  propLogic30 _ _ _ fact174 («conditional_rule.sum-sequential» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact176 : ¬(FrechetUrysohnSpace TopologyByExample.MisraE0) :=
  propLogic9 _ _ _ fact124 fact173 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact177 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic30 _ _ _ fact176 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact178 : ¬(FirstCountableTopology TopologyByExample.MisraE0) :=
  propLogic72 _ _ _ _ fact123 fact98 fact173 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact179 : ¬(FirstCountableTopology (sp10)) :=
  propLogic30 _ _ _ fact178 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact180 : TopologyByExample.SequentiallyDiscreteSpace (sp10) :=
  propLogic31 _ _ _ fact124 Shared00.fact90 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact181 : ¬(TopologyByExample.CountablyTightSpace (sp10)) :=
  propLogic29 _ _ _ Shared00.fact84 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact182 : T1Space (sp4) :=
  propLogic31 _ _ _ Shared03.fact96 fact46 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact183 : TopologyByExample.UniqueSequentialLimitsSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact97 fact128 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact184 : TopologyByExample.KCSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact82 fact85 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact185 : TopologyByExample.KCSquare TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact186 : TopologyByExample.KCSquare (sp4) :=
  propLogic31 _ _ _ Shared03.fact85 fact185 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact187 : T2Space (sp4) :=
  propLogic31 _ _ _ Shared03.fact84 fact45 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact188 : ¬(CompactSpace (sp4)) :=
  propLogic29 _ _ _ fact58 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact189 : CountablyCompactSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact73 fact61 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact190 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic30 _ _ _ Shared03.fact68 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact191 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic29 _ _ _ fact66 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact192 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact71 fact86 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact193 : ¬(SequentialSpace (sp4)) :=
  propLogic30 _ _ _ Shared03.fact79 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact194 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic30 _ _ _ Shared03.fact80 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact195 : ¬(FirstCountableTopology (sp4)) :=
  propLogic30 _ _ _ Shared03.fact78 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact196 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic30 _ _ _ Shared03.fact95 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact197 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic30 _ _ _ Shared03.fact72 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NovakSpace.Carrier)))
private theorem fact198 : T1Space (sp9) :=
  propLogic31 _ _ _ fact46 Shared00.fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact199 : TopologyByExample.UniqueSequentialLimitsSpace (sp9) :=
  propLogic31 _ _ _ fact128 Shared00.fact98 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact200 : TopologyByExample.KCSpace (sp9) :=
  propLogic31 _ _ _ fact85 Shared00.fact78 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact201 : TopologyByExample.KCSquare (sp9) :=
  propLogic31 _ _ _ fact185 Shared00.fact92 («conditional_rule.sum-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact202 : T2Space (sp9) :=
  propLogic31 _ _ _ fact45 Shared00.fact77 («conditional_rule.sum-t2» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact203 : ¬(CompactSpace (sp9)) :=
  propLogic30 _ _ _ fact58 («conditional_rule.sum-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact204 : CountablyCompactSpace (sp9) :=
  propLogic31 _ _ _ fact61 Shared00.fact85 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact205 : ¬(TopologyByExample.AnticompactSpace (sp9)) :=
  propLogic29 _ _ _ Shared00.fact74 («conditional_rule.sum-anticompact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact206 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic30 _ _ _ fact66 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact207 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic31 _ _ _ fact86 Shared00.fact79 («conditional_rule.sum-coherent» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact208 : ¬(SequentialSpace (sp9)) :=
  propLogic30 _ _ _ fact89 («conditional_rule.sum-sequential» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact209 : ¬(FrechetUrysohnSpace (sp9)) :=
  propLogic30 _ _ _ fact91 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact210 : ¬(FirstCountableTopology (sp9)) :=
  propLogic30 _ _ _ fact93 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact211 : TopologyByExample.SequentiallyDiscreteSpace (sp9) :=
  propLogic31 _ _ _ fact142 Shared00.fact90 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
private theorem fact212 : ¬(TopologyByExample.CountablyTightSpace (sp9)) :=
  propLogic29 _ _ _ Shared00.fact84 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)) (Y := (Ultrafilter ℕ)))
-- 000000001000000: sum(odd-even, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (256 : Nat).testBit i.val) :=
  Core.mk_realises 256 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_true fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (256 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises10⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 256 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact14))
-- 000000001010001: sum(telophase, sum(odd-even, franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact16, fact18, fact20, fact22, fact24, fact26, fact28, fact30, fact32, fact33, fact35, fact37, fact39, fact41, fact43⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (17664 : Nat).testBit i.val) :=
  Core.mk_realises 17664 (dec_false fact16) (dec_false fact18) (dec_false fact20) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact30) (dec_true fact32) (dec_false fact33) (dec_true fact35) (dec_false fact37) (dec_false fact39) (dec_false fact41) (dec_true fact43)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17664 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, realises11⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))), inferInstance, ?_⟩
    exact Core.mk_realises 17664 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact30)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact43))
-- 000000001110001: sum(odd-even, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))) := ⟨fact15, fact17, fact19, fact21, fact23, fact25, fact27, fact29, fact31, fact44, fact34, fact36, fact38, fact40, fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (18176 : Nat).testBit i.val) :=
  Core.mk_realises 18176 (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_true fact31) (dec_true fact44) (dec_true fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_true fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18176 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, realises15⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 18176 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact29)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact31)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact44)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact42))
-- 100000100000000: sum(long-circle, sum(telophase, novak-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))))) := ⟨fact48, fact50, fact52, fact54, fact56, fact60, fact63, fact64, fact68, fact70, fact71, fact72, fact73, fact74, fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))) = (fun i ↦ (65 : Nat).testBit i.val) :=
  Core.mk_realises 65 (dec_true fact48) (dec_false fact50) (dec_false fact52) (dec_false fact54) (dec_false fact56) (dec_false fact60) (dec_true fact63) (dec_false fact64) (dec_false fact68) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (65 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))), inferInstance, realises76⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (TopologyByExample.NovakSpace.Carrier))), inferInstance, ?_⟩
    exact Core.mk_realises 65 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact75))
-- 100000100100000: sum(novak-space, sum(long-circle, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact87, fact90, fact92, fact94, fact95, fact96⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (577 : Nat).testBit i.val) :=
  Core.mk_realises 577 (dec_true fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true fact82) (dec_false fact83) (dec_false fact84) (dec_true fact87) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact95) (dec_false fact96)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (577 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, realises81⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 577 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact96))
-- 110000000000010: sum(misra-e0, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact99, fact102, fact103, fact104, fact105, fact109, fact110, fact111, fact118, fact119, fact120, fact121, fact122, fact125, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (8195 : Nat).testBit i.val) :=
  Core.mk_realises 8195 (dec_true fact99) (dec_true fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact125) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8195 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises111⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 8195 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact99)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact122)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact126))
-- 110000100000010: sum(novak-space, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact127, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact143, fact144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (8259 : Nat).testBit i.val) :=
  Core.mk_realises 8259 (dec_true fact127) (dec_true fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_true fact143) (dec_false fact144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8259 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises115⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 8259 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact127)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact133)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact137)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact140)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact144))
-- 111110000100000: sum(misra-e0, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (T1Space ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (T2Space ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SequentialSpace ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact145, fact146, fact147, fact149, fact150, fact151, fact152, fact153, fact154, fact156, fact157, fact158, fact159, fact160, fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (543 : Nat).testBit i.val) :=
  Core.mk_realises 543 (dec_true fact145) (dec_true fact146) (dec_true fact147) (dec_true fact149) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_true fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (543 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, realises136⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MisraE0) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ?_⟩
    exact Core.mk_realises 543 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact145)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact146)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact147)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact149)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact153)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact154)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact156)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact157)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact158)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact159)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact160)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact161))
-- 111110000100010: sum(misra-e0, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (T1Space ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (T2Space ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) := ⟨fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact175, fact177, fact179, fact180, fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8735 : Nat).testBit i.val) :=
  Core.mk_realises 8735 (dec_true fact162) (dec_true fact163) (dec_true fact164) (dec_true fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_true fact171) (dec_false fact175) (dec_false fact177) (dec_false fact179) (dec_true fact180) (dec_false fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8735 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)), inferInstance, realises138⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8735 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact162)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact163)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact164)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact165)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact166)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact167)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact168)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact169)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact170)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact171)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact175)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact177)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact179)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact180)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact181))
-- 111110100100000: sum(long-circle, novak-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier)))) := ⟨fact182, fact183, fact184, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier)) = (fun i ↦ (607 : Nat).testBit i.val) :=
  Core.mk_realises 607 (dec_true fact182) (dec_true fact183) (dec_true fact184) (dec_true fact186) (dec_true fact187) (dec_false fact188) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (607 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, realises150⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (TopologyByExample.NovakSpace.Carrier)), inferInstance, ?_⟩
    exact Core.mk_realises 607 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact182)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact183)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact184)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact186)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact187)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact188)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact189)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact190)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact191)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact192)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact193)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact194)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact195)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact196)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact197))
-- 111110100100010: sum(novak-space, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (T1Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (T2Space ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (CountablyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)))) := ⟨fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8799 : Nat).testBit i.val) :=
  Core.mk_realises 8799 (dec_true fact198) (dec_true fact199) (dec_true fact200) (dec_true fact201) (dec_true fact202) (dec_false fact203) (dec_true fact204) (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8799 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)), inferInstance, realises151⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.NovakSpace.Carrier) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8799 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact198)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact199)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact200)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact201)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr fact202)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact203)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact204)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact205)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact206)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact207)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact208)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact209)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact210)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr fact211)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact212))
end TopologyByExample.Slices.WeakSeparation.Witnesses
