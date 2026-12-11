/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Slices.WeakSeparation.WitnessCore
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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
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
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev sp0 := (OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))
private noncomputable abbrev sp1 := (OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp2 := (TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp3 := (TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp4 := (OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp5 := (OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp6 := (ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)
private noncomputable abbrev sp7 := (TopologyByExample.Appert) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp8 := (ℝ × ℝ) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : T1Space (sp8) :=
  propLogic25 _ _ _ Shared01.fact201 Shared03.fact21 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1 : T1Space (sp2) :=
  propLogic25 _ _ _ Shared03.fact191 fact0 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact2 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic24 _ _ _ Shared03.fact39 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact3 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic24 _ _ _ fact2 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic24 _ _ _ Shared03.fact23 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact5 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic24 _ _ _ fact4 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact6 : ¬(TopologyByExample.KCSquare (sp8)) :=
  propLogic24 _ _ _ Shared03.fact36 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact7 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic24 _ _ _ fact6 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact8 : ¬(T2Space (sp8)) :=
  propLogic24 _ _ _ Shared03.fact35 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact9 : ¬(T2Space (sp2)) :=
  propLogic24 _ _ _ fact8 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact10 : ¬(CompactSpace (sp8)) :=
  propLogic26 _ _ _ Shared01.fact178 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact11 : ¬(CompactSpace (sp2)) :=
  propLogic24 _ _ _ fact10 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact12 : ¬(CountablyCompactSpace (sp8)) :=
  propLogic26 _ _ _ Shared01.fact187 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact13 : ¬(CountablyCompactSpace (sp2)) :=
  propLogic24 _ _ _ fact12 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact14 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact15 : LocallyCompactSpace (sp8) :=
  propLogic25 _ _ _ Shared01.fact195 Shared03.fact37 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact16 : LocallyCompactSpace (sp2) :=
  propLogic25 _ _ _ Shared03.fact214 fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact17 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic25 _ _ _ Shared01.fact176 Shared03.fact26 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact18 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic25 _ _ _ Shared03.fact174 fact17 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact19 : SequentialSpace (sp8) :=
  propLogic25 _ _ _ Shared01.fact196 Shared03.fact38 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact20 : SequentialSpace (sp2) :=
  propLogic25 _ _ _ Shared03.fact178 fact19 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact21 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic26 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact22 : ¬(FirstCountableTopology (sp2)) :=
  propLogic26 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact23 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic26 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact24 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic25 _ _ _ Shared01.fact183 Shared03.fact31 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact25 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic25 _ _ _ Shared03.fact179 fact24 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp8)))
private theorem fact26 : ¬(TopologyByExample.AnticompactSpace (sp8)) :=
  propLogic24 _ _ _ Shared03.fact24 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact27 : FrechetUrysohnSpace (sp8) :=
  propLogic25 _ _ _ Shared01.fact190 Shared03.fact34 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact28 : FirstCountableTopology (sp8) :=
  propLogic25 _ _ _ Shared01.fact189 Shared03.fact33 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact29 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp8)) :=
  propLogic24 _ _ _ Shared03.fact40 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact30 : T1Space ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ)) :=
  propLogic25 _ _ _ Shared02.fact247 Shared02.fact178 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (OnePoint ℚ)))
private theorem fact31 : T1Space (sp0) :=
  propLogic25 _ _ _ Shared03.fact96 fact30 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))
private theorem fact32 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))) :=
  propLogic26 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (OnePoint ℚ)))
private theorem fact33 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic24 _ _ _ fact32 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))
private theorem fact34 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))) :=
  propLogic26 _ _ _ Shared02.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (OnePoint ℚ)))
private theorem fact35 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic24 _ _ _ fact34 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))
private theorem fact36 : ¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))) :=
  propLogic24 _ _ _ Shared02.fact174 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (OnePoint ℚ)))
private theorem fact37 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic24 _ _ _ fact36 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))
private theorem fact38 : ¬(T2Space ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))) :=
  propLogic24 _ _ _ Shared02.fact173 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (OnePoint ℚ)))
private theorem fact39 : ¬(T2Space (sp0)) :=
  propLogic24 _ _ _ fact38 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))
private theorem fact40 : CompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ)) :=
  propLogic25 _ _ _ Shared02.fact234 Shared02.fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint ℚ)))
private theorem fact41 : CompactSpace (sp0) :=
  propLogic25 _ _ _ Shared03.fact63 fact40 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))
private theorem fact42 : CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ)) :=
  propLogic25 _ _ _ Shared02.fact235 Shared02.fact169 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint ℚ)))
private theorem fact43 : CountablyCompactSpace (sp0) :=
  propLogic25 _ _ _ Shared03.fact73 fact42 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))
private theorem fact44 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact68 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))
private theorem fact45 : ¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))) :=
  propLogic24 _ _ _ Shared02.fact176 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint ℚ)))
private theorem fact46 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic24 _ _ _ fact45 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))
private theorem fact47 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))) :=
  propLogic26 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (OnePoint ℚ)))
private theorem fact48 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic24 _ _ _ fact47 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))
private theorem fact49 : ¬(SequentialSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact79 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))
private theorem fact50 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact80 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))
private theorem fact51 : ¬(FirstCountableTopology (sp0)) :=
  propLogic26 _ _ _ Shared03.fact78 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))
private theorem fact52 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact95 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))
private theorem fact53 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic26 _ _ _ Shared03.fact72 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))
private theorem fact54 : T1Space (sp3) :=
  propLogic25 _ _ _ Shared02.fact247 Shared03.fact100 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact55 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic26 _ _ _ Shared02.fact253 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact56 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact101 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact57 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic24 _ _ _ Shared03.fact120 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact58 : ¬(T2Space (sp3)) :=
  propLogic24 _ _ _ Shared03.fact134 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact59 : CompactSpace (sp3) :=
  propLogic25 _ _ _ Shared02.fact234 Shared03.fact104 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact60 : CountablyCompactSpace (sp3) :=
  propLogic25 _ _ _ Shared02.fact235 Shared03.fact109 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact61 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact102 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact62 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact124 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact63 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic26 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact64 : ¬(SequentialSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact127 («conditional_rule.sum-sequential» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact65 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact119 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact66 : ¬(FirstCountableTopology (sp3)) :=
  propLogic24 _ _ _ Shared03.fact118 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact67 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic24 _ _ _ Shared03.fact129 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact68 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic25 _ _ _ Shared02.fact232 Shared03.fact108 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact69 : T1Space (sp1) :=
  propLogic69 _ _ _ Shared02.fact178 Shared01.fact237 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact70 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic71 _ _ _ Shared01.fact239 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint ℚ)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact71 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic71 _ _ _ Shared01.fact225 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact72 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic70 _ _ _ Shared02.fact174 («conditional_rule.sum-kc-square» (X := (OnePoint ℚ)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact73 : ¬(T2Space (sp1)) :=
  propLogic70 _ _ _ Shared02.fact173 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact74 : CompactSpace (sp1) :=
  propLogic69 _ _ _ Shared02.fact168 Shared01.fact216 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact75 : CountablyCompactSpace (sp1) :=
  propLogic69 _ _ _ Shared02.fact169 Shared01.fact221 («conditional_rule.sum-countably-compact» (X := (OnePoint ℚ)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact76 : ¬(Finite (OnePoint ℚ)) :=
  propLogic64 _ _ Shared03.fact165 («conditional_rule.one-point-compactification-finite» (X := (ℚ)))
private theorem fact77 : ¬(TopologyByExample.AnticompactSpace (OnePoint ℚ)) :=
  propLogic39 _ _ _ Shared02.fact168 fact76 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (OnePoint ℚ)))
private theorem fact78 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic70 _ _ _ fact77 («conditional_rule.sum-anticompact» (X := (OnePoint ℚ)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact79 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic70 _ _ _ Shared02.fact176 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact80 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic69 _ _ _ Shared02.fact167 Shared01.fact213 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact81 : ¬(SequentialSpace (sp1)) :=
  propLogic71 _ _ _ Shared01.fact229 («conditional_rule.sum-sequential» (X := (OnePoint ℚ)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact82 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic71 _ _ _ Shared01.fact224 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint ℚ)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact83 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
private theorem fact84 : ¬(FirstCountableTopology (sp1)) :=
  propLogic70 _ _ _ fact83 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact85 : FrechetUrysohnSpace ℚ :=
  propLogic4 _ _ Shared03.fact166 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℚ)))
private theorem fact86 : ¬(DiscreteTopology ℚ) :=
  propLogic1 _ _ Shared03.fact167 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
private theorem fact87 : ¬(TopologyByExample.SequentiallyDiscreteSpace ℚ) :=
  propLogic7 _ _ _ fact85 fact86 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (ℚ)))
private theorem fact88 : TopologyByExample.HasNontrivialConvergentSequence ℚ :=
  propLogic74 _ _ _ Shared03.fact170 fact87 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (ℚ)) (h2 := h2))
private theorem fact89 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint ℚ) :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (ℚ)))
private theorem fact90 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint ℚ)) :=
  propLogic15 _ _ fact89 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint ℚ)))
private theorem fact91 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic70 _ _ _ fact90 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint ℚ)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact92 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic71 _ _ _ Shared01.fact218 («conditional_rule.sum-countable-tightness» (X := (OnePoint ℚ)) (Y := ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))
private theorem fact93 : T1Space (sp6) :=
  propLogic25 _ _ _ Shared01.fact201 Shared01.fact32 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact94 : TopologyByExample.UniqueSequentialLimitsSpace (sp6) :=
  propLogic25 _ _ _ Shared01.fact202 Shared01.fact41 («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact95 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic24 _ _ _ Shared01.fact36 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact96 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic24 _ _ _ Shared01.fact37 («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact97 : ¬(T2Space (sp6)) :=
  propLogic24 _ _ _ Shared01.fact40 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact98 : ¬(CompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared01.fact178 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact99 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared01.fact187 («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact100 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic24 _ _ _ Shared01.fact26 («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact101 : LocallyCompactSpace (sp6) :=
  propLogic25 _ _ _ Shared01.fact195 Shared01.fact38 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact102 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic24 _ _ _ Shared01.fact25 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact103 : ¬(SequentialSpace (sp6)) :=
  propLogic24 _ _ _ Shared01.fact34 («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact104 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic24 _ _ _ Shared01.fact35 («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact105 : ¬(FirstCountableTopology (sp6)) :=
  propLogic24 _ _ _ Shared01.fact33 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact106 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic26 _ _ _ Shared01.fact199 («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact107 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic24 _ _ _ Shared01.fact30 («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact108 : T1Space (sp4) :=
  propLogic31 _ _ _ Shared02.fact178 Shared01.fact32 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact109 : TopologyByExample.UniqueSequentialLimitsSpace (sp4) :=
  propLogic31 _ _ _ Shared02.fact179 Shared01.fact41 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact110 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic29 _ _ _ Shared01.fact36 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact111 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic29 _ _ _ Shared01.fact37 («conditional_rule.sum-kc-square» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact112 : ¬(T2Space (sp4)) :=
  propLogic29 _ _ _ Shared01.fact40 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact113 : CompactSpace (sp4) :=
  propLogic31 _ _ _ Shared02.fact168 Shared01.fact29 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact114 : CountablyCompactSpace (sp4) :=
  propLogic31 _ _ _ Shared02.fact169 Shared01.fact31 («conditional_rule.sum-countably-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact115 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic29 _ _ _ Shared01.fact26 («conditional_rule.sum-anticompact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact116 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic30 _ _ _ Shared02.fact176 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact117 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic29 _ _ _ Shared01.fact25 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact118 : ¬(SequentialSpace (sp4)) :=
  propLogic29 _ _ _ Shared01.fact34 («conditional_rule.sum-sequential» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact119 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic29 _ _ _ Shared01.fact35 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact120 : ¬(FirstCountableTopology (sp4)) :=
  propLogic29 _ _ _ Shared01.fact33 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact121 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic30 _ _ _ fact90 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact122 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic29 _ _ _ Shared01.fact30 («conditional_rule.sum-countable-tightness» (X := (OnePoint ℚ)) (Y := (TopologyByExample.DoubleUltrafilter.Space)))
private theorem fact123 : T1Space (sp7) :=
  propLogic25 _ _ _ Shared03.fact4 Shared02.fact178 («conditional_rule.sum-t1» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact124 : TopologyByExample.UniqueSequentialLimitsSpace (sp7) :=
  propLogic25 _ _ _ Shared03.fact20 Shared02.fact179 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact125 : TopologyByExample.KCSpace (sp7) :=
  propLogic25 _ _ _ Shared03.fact17 Shared02.fact171 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact126 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic24 _ _ _ Shared02.fact174 («conditional_rule.sum-kc-square» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact127 : ¬(T2Space (sp7)) :=
  propLogic24 _ _ _ Shared02.fact173 («conditional_rule.sum-t2» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact128 : ¬(CompactSpace (sp7)) :=
  propLogic26 _ _ _ Shared03.fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact129 : ¬(CountablyCompactSpace (sp7)) :=
  propLogic26 _ _ _ Shared03.fact13 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact130 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic24 _ _ _ fact77 («conditional_rule.sum-anticompact» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact131 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic26 _ _ _ Shared03.fact18 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact132 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic25 _ _ _ Shared03.fact1 Shared02.fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact133 : ¬(SequentialSpace (sp7)) :=
  propLogic26 _ _ _ Shared03.fact19 («conditional_rule.sum-sequential» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact134 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic26 _ _ _ Shared03.fact15 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact135 : ¬(FirstCountableTopology (sp7)) :=
  propLogic26 _ _ _ Shared03.fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact136 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic24 _ _ _ fact90 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact137 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
private theorem fact138 : TopologyByExample.HereditarilySeparableSpace (OnePoint ℚ) :=
  propLogic4 _ _ fact137 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (OnePoint ℚ)))
private theorem fact139 : TopologyByExample.CountablyTightSpace (OnePoint ℚ) :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint ℚ)))
private theorem fact140 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic25 _ _ _ Shared03.fact11 fact139 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Appert)) (Y := (OnePoint ℚ)))
private theorem fact141 : T1Space (sp5) :=
  propLogic31 _ _ _ Shared03.fact96 Shared02.fact178 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint ℚ)))
private theorem fact142 : TopologyByExample.UniqueSequentialLimitsSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact97 Shared02.fact179 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint ℚ)))
private theorem fact143 : TopologyByExample.KCSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact82 Shared02.fact171 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint ℚ)))
private theorem fact144 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic29 _ _ _ Shared02.fact174 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint ℚ)))
private theorem fact145 : ¬(T2Space (sp5)) :=
  propLogic29 _ _ _ Shared02.fact173 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint ℚ)))
private theorem fact146 : CompactSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact63 Shared02.fact168 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint ℚ)))
private theorem fact147 : CountablyCompactSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact73 Shared02.fact169 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint ℚ)))
private theorem fact148 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic30 _ _ _ Shared03.fact68 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint ℚ)))
private theorem fact149 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic29 _ _ _ Shared02.fact176 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint ℚ)))
private theorem fact150 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact71 Shared02.fact167 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint ℚ)))
private theorem fact151 : ¬(SequentialSpace (sp5)) :=
  propLogic30 _ _ _ Shared03.fact79 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint ℚ)))
private theorem fact152 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic30 _ _ _ Shared03.fact80 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint ℚ)))
private theorem fact153 : ¬(FirstCountableTopology (sp5)) :=
  propLogic30 _ _ _ Shared03.fact78 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint ℚ)))
private theorem fact154 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic30 _ _ _ Shared03.fact95 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint ℚ)))
private theorem fact155 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic30 _ _ _ Shared03.fact72 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (OnePoint ℚ)))
-- 100000001110001: sum(franklin-compact, sum(plane, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1, fact3, fact5, fact7, fact9, fact11, fact13, fact14, fact16, fact18, fact20, fact21, fact22, fact23, fact25⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (18177 : Nat).testBit i.val) :=
  Core.mk_realises 18177 (dec_true fact1) (dec_false fact3) (dec_false fact5) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact14) (dec_true fact16) (dec_true fact18) (dec_true fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_true fact25)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18177 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, realises73⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 18177 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact14)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact16)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact18)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact23)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact25))
-- 100000001111101: sum(plane, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) := ⟨fact0, fact2, fact4, fact6, fact8, fact10, fact12, fact26, fact15, fact17, fact19, fact27, fact28, fact29, fact24⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (24321 : Nat).testBit i.val) :=
  Core.mk_realises 24321 (dec_true fact0) (dec_false fact2) (dec_false fact4) (dec_false fact6) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact26) (dec_true fact15) (dec_true fact17) (dec_true fact19) (dec_true fact27) (dec_true fact28) (dec_false fact29) (dec_true fact24)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24321 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)), inferInstance, realises75⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 24321 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact15)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact17)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact27)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact29)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact24))
-- 100001100000000: sum(long-circle, sum(telophase, opc-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ)))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))))) := ⟨fact31, fact33, fact35, fact37, fact39, fact41, fact43, fact44, fact46, fact48, fact49, fact50, fact51, fact52, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))) = (fun i ↦ (97 : Nat).testBit i.val) :=
  Core.mk_realises 97 (dec_true fact31) (dec_false fact33) (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_true fact41) (dec_true fact43) (dec_false fact44) (dec_false fact46) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (97 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))), inferInstance, realises94⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.Telophase) ⊕ (OnePoint ℚ))), inferInstance, ?_⟩
    exact Core.mk_realises 97 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact39)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact41)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact53))
-- 100001100000001: sum(telophase, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (T1Space ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (CountablyCompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SequentialSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (16481 : Nat).testBit i.val) :=
  Core.mk_realises 16481 (dec_true fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_true fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_true fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16481 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, realises95⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Telophase) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, ?_⟩
    exact Core.mk_realises 16481 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact58)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact59)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact68))
-- 100001100100000: sum(opc-rationals, sum(long-circle, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (T1Space ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CountablyCompactSpace ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SequentialSpace ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact78, fact79, fact80, fact81, fact82, fact84, fact91, fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (609 : Nat).testBit i.val) :=
  Core.mk_realises 609 (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_true fact74) (dec_true fact75) (dec_false fact78) (dec_false fact79) (dec_true fact80) (dec_false fact81) (dec_false fact82) (dec_false fact84) (dec_false fact91) (dec_false fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (609 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, realises98⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint ℚ) ⊕ ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 609 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact74)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact92))
-- 110000001000000: sum(plane, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (259 : Nat).testBit i.val) :=
  Core.mk_realises 259 (dec_true fact93) (dec_true fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_true fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (259 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises112⟩
  | let smallEquiv := (equivShrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 259 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact93)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact107))
-- 110001100000000: sum(opc-rationals, double-ultrafilter)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (CountablyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(SequentialSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)))) := ⟨fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)) = (fun i ↦ (99 : Nat).testBit i.val) :=
  Core.mk_realises 99 (dec_true fact108) (dec_true fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_true fact113) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (99 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, realises118⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint ℚ) ⊕ (TopologyByExample.DoubleUltrafilter.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 99 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact108)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact112)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact113)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact122))
-- 111000000100001: sum(appert-space, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (T1Space ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))) ∧ (¬(SequentialSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))) := ⟨fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)) = (fun i ↦ (16903 : Nat).testBit i.val) :=
  Core.mk_realises 16903 (dec_true fact123) (dec_true fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_true fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_true fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16903 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.Appert) ⊕ (OnePoint ℚ)), inferInstance, realises122⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.Appert) ⊕ (OnePoint ℚ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.Appert) ⊕ (OnePoint ℚ)), inferInstance, ?_⟩
    exact Core.mk_realises 16903 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact123)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact124)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact131)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact135)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact136)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact140))
-- 111001100100000: sum(long-circle, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ)))) := ⟨fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ)) = (fun i ↦ (615 : Nat).testBit i.val) :=
  Core.mk_realises 615 (dec_true fact141) (dec_true fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_true fact146) (dec_true fact147) (dec_false fact148) (dec_false fact149) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (615 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ)), inferInstance, realises128⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.OpenLongRay) ⊕ (OnePoint ℚ)), inferInstance, ?_⟩
    exact Core.mk_realises 615 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact141)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact142)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact145)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact146)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact147)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact148)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact149)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact153)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact154)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact155))
-- 111110001111101: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (T1Space (ℝ × ℝ)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ)) ∧ (TopologyByExample.KCSpace (ℝ × ℝ)) ∧ (TopologyByExample.KCSquare (ℝ × ℝ)) ∧ (T2Space (ℝ × ℝ)) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (¬(CountablyCompactSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.AnticompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (TopologyByExample.CoherentSpace (ℝ × ℝ)) ∧ (SequentialSpace (ℝ × ℝ)) ∧ (FrechetUrysohnSpace (ℝ × ℝ)) ∧ (FirstCountableTopology (ℝ × ℝ)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (ℝ × ℝ))) ∧ (TopologyByExample.CountablyTightSpace (ℝ × ℝ)) := ⟨Shared01.fact201, Shared01.fact202, Shared01.fact175, Shared01.fact191, Shared01.fact174, Shared01.fact178, Shared01.fact187, Shared01.fact171, Shared01.fact195, Shared01.fact176, Shared01.fact196, Shared01.fact190, Shared01.fact189, Shared01.fact199, Shared01.fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (24351 : Nat).testBit i.val) :=
  Core.mk_realises 24351 (dec_true Shared01.fact201) (dec_true Shared01.fact202) (dec_true Shared01.fact175) (dec_true Shared01.fact191) (dec_true Shared01.fact174) (dec_false Shared01.fact178) (dec_false Shared01.fact187) (dec_false Shared01.fact171) (dec_true Shared01.fact195) (dec_true Shared01.fact176) (dec_true Shared01.fact196) (dec_true Shared01.fact190) (dec_true Shared01.fact189) (dec_false Shared01.fact199) (dec_true Shared01.fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24351 : Nat).testBit i.val) := by
  first
  | exact ⟨(ℝ × ℝ), inferInstance, realises146⟩
  | let smallEquiv := (equivShrink.{0} (ℝ × ℝ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (ℝ × ℝ), inferInstance, ?_⟩
    exact Core.mk_realises 24351 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.fact201)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.fact202)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.fact175)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared01.fact191)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared01.fact174)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact178)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact187)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact171)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact195)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact176)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.fact196)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.fact190)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared01.fact189)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact199)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.fact183))
end TopologyByExample.Slices.WeakSeparation.Witnesses
