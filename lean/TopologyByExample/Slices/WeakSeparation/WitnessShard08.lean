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
import TopologyByExample.Spaces.DoubleEndpointUS
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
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
Generated witness proof shard 08 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)
private noncomputable abbrev sp1 := (TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)
private noncomputable abbrev sp2 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)
private noncomputable abbrev sp3 := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)
private noncomputable abbrev sp4 := (TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp5 := (ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp6 := (ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)
private noncomputable abbrev sp7 := (ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp8 := ℕ → TopologyByExample.OmegaOne
private theorem fact0 : ¬(T1Space (sp6)) :=
  propLogic26 _ _ _ Shared02.fact158 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact164 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact144 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact3 : ¬(TopologyByExample.KCSquare (sp6)) :=
  propLogic26 _ _ _ Shared02.fact145 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact4 : ¬(T2Space (sp6)) :=
  propLogic26 _ _ _ Shared02.fact163 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact5 : ¬(CompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact126 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact6 : ¬(CountablyCompactSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact133 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact7 : ¬(TopologyByExample.AnticompactSpace (sp6)) :=
  propLogic24 _ _ _ Shared00.fact180 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact8 : LocallyCompactSpace (sp6) :=
  propLogic25 _ _ _ Shared02.fact151 Shared00.fact191 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact9 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic24 _ _ _ Shared02.fact228 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact10 : SequentialSpace (sp6) :=
  propLogic25 _ _ _ Shared02.fact152 Shared02.fact245 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact11 : FrechetUrysohnSpace (sp6) :=
  propLogic25 _ _ _ Shared02.fact140 Shared02.fact244 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact12 : FirstCountableTopology (sp6) :=
  propLogic25 _ _ _ Shared02.fact139 Shared02.fact243 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact13 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp6)) :=
  propLogic26 _ _ _ Shared02.fact157 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact14 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic25 _ _ _ Shared02.fact129 Shared02.fact232 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (TopologyByExample.Telophase)))
private theorem fact15 : ¬(T1Space (sp5)) :=
  propLogic26 _ _ _ Shared02.fact158 («conditional_rule.sum-t1» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact16 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact164 («conditional_rule.sum-unique-sequential-limits» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact17 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact144 («conditional_rule.sum-kc-space» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact18 : ¬(TopologyByExample.KCSquare (sp5)) :=
  propLogic26 _ _ _ Shared02.fact145 («conditional_rule.sum-kc-square» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact19 : ¬(T2Space (sp5)) :=
  propLogic26 _ _ _ Shared02.fact163 («conditional_rule.sum-t2» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact20 : ¬(CompactSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact126 («conditional_rule.sum-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact21 : ¬(CountablyCompactSpace (sp5)) :=
  propLogic26 _ _ _ Shared02.fact133 («conditional_rule.sum-countably-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact22 : ¬(TopologyByExample.AnticompactSpace (sp5)) :=
  propLogic24 _ _ _ Shared03.fact68 («conditional_rule.sum-anticompact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact23 : LocallyCompactSpace (sp5) :=
  propLogic25 _ _ _ Shared02.fact151 Shared03.fact88 («conditional_rule.sum-locally-compact» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact24 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic25 _ _ _ Shared02.fact123 Shared03.fact71 («conditional_rule.sum-coherent» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact25 : ¬(SequentialSpace (sp5)) :=
  propLogic24 _ _ _ Shared03.fact79 («conditional_rule.sum-sequential» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact26 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic24 _ _ _ Shared03.fact80 («conditional_rule.sum-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact27 : ¬(FirstCountableTopology (sp5)) :=
  propLogic24 _ _ _ Shared03.fact78 («conditional_rule.sum-first-countable» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact28 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp5)) :=
  propLogic24 _ _ _ Shared03.fact95 («conditional_rule.sum-sequentially-discrete» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact29 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic24 _ _ _ Shared03.fact72 («conditional_rule.sum-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition30 : Nonempty TopologyByExample.OmegaOne := by
  have h63 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h63
private theorem fact31 : ¬(T1Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  have _h64 : Nonempty TopologyByExample.OmegaOne := condition30
  propLogic65 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact32 : ¬(T1Space (sp2)) :=
  propLogic29 _ _ _ fact31 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact33 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact34 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp2)) :=
  propLogic29 _ _ _ fact33 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact35 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  have _h73 : Nonempty TopologyByExample.OmegaOne := condition30
  propLogic65 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact36 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic29 _ _ _ fact35 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact37 : ¬(TopologyByExample.KCSquare (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact38 : ¬(TopologyByExample.KCSquare (sp2)) :=
  propLogic29 _ _ _ fact37 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact39 : ¬(T2Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  have _h82 : Nonempty TopologyByExample.OmegaOne := condition30
  propLogic65 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact40 : ¬(T2Space (sp2)) :=
  propLogic29 _ _ _ fact39 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact41 : ¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic64 _ _ Shared01.fact124 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact42 : ¬(CompactSpace (sp2)) :=
  propLogic29 _ _ _ fact41 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact43 : CountablyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic45 _ _ Shared01.fact123 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact44 : CountablyCompactSpace (sp2) :=
  propLogic31 _ _ _ Shared03.fact109 fact43 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact45 : ¬(TopologyByExample.AnticompactSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact102 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact46 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact124 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact47 : TopologyByExample.KCSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ Shared01.fact120 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOne)))
private theorem fact48 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OmegaOne)))
private theorem fact49 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic45 _ _ fact48 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OmegaOne)))
private theorem fact50 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic31 _ _ _ Shared03.fact103 fact49 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact51 : ¬(SequentialSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact127 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact52 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic30 _ _ _ Shared03.fact119 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact53 : ¬(FirstCountableTopology (sp2)) :=
  propLogic30 _ _ _ Shared03.fact118 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact54 : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic73 _ _ Shared01.fact155 («conditional_rule.closed-extension-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)))
private theorem fact55 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact54 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact56 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp2)) :=
  propLogic29 _ _ _ fact55 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact57 : FrechetUrysohnSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ Shared00.fact41 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OmegaOne)))
private theorem fact58 : SequentialSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact57 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OmegaOne)))
private theorem fact59 : TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OmegaOne)))
private theorem fact60 : TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic73 _ _ fact59 («conditional_rule.closed-extension-countable-tightness» (X := (TopologyByExample.OmegaOne)))
private theorem fact61 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic31 _ _ _ Shared03.fact108 fact60 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact62 : ¬(T1Space (sp0)) :=
  propLogic24 _ _ _ fact31 («conditional_rule.sum-t1» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact63 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp0)) :=
  propLogic24 _ _ _ fact33 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact64 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic24 _ _ _ fact35 («conditional_rule.sum-kc-space» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact65 : ¬(TopologyByExample.KCSquare (sp0)) :=
  propLogic24 _ _ _ fact37 («conditional_rule.sum-kc-square» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact66 : ¬(T2Space (sp0)) :=
  propLogic24 _ _ _ fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact67 : ¬(CompactSpace (sp0)) :=
  propLogic24 _ _ _ fact41 («conditional_rule.sum-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact68 : CountablyCompactSpace (sp0) :=
  propLogic25 _ _ _ Shared00.fact214 fact43 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact69 : ¬(TopologyByExample.AnticompactSpace (sp0)) :=
  propLogic26 _ _ _ Shared00.fact206 («conditional_rule.sum-anticompact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact70 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic26 _ _ _ Shared00.fact220 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic25 _ _ _ Shared00.fact209 fact49 («conditional_rule.sum-coherent» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact72 : SequentialSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic73 _ _ fact58 («conditional_rule.closed-extension-sequential» (X := (TopologyByExample.OmegaOne)))
private theorem fact73 : SequentialSpace (sp0) :=
  propLogic25 _ _ _ Shared00.fact212 fact72 («conditional_rule.sum-sequential» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact74 : FrechetUrysohnSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic73 _ _ fact57 («conditional_rule.closed-extension-frechet-urysohn» (X := (TopologyByExample.OmegaOne)))
private theorem fact75 : FrechetUrysohnSpace (sp0) :=
  propLogic25 _ _ _ Shared00.fact211 fact74 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact76 : ¬(FirstCountableTopology (sp0)) :=
  propLogic26 _ _ _ Shared00.fact203 («conditional_rule.sum-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact77 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp0)) :=
  propLogic24 _ _ _ fact55 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact78 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic25 _ _ _ Shared00.fact213 fact60 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact79 : ¬(T1Space (sp1)) :=
  propLogic24 _ _ _ fact31 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact80 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp1)) :=
  propLogic24 _ _ _ fact33 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact81 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic24 _ _ _ fact35 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact82 : ¬(TopologyByExample.KCSquare (sp1)) :=
  propLogic24 _ _ _ fact37 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact83 : ¬(T2Space (sp1)) :=
  propLogic24 _ _ _ fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact84 : ¬(CompactSpace (sp1)) :=
  propLogic24 _ _ _ fact41 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact85 : CountablyCompactSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact181 fact43 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact86 : ¬(TopologyByExample.AnticompactSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact87 : LocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic45 _ _ Shared01.fact158 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact88 : LocallyCompactSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact214 fact87 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact89 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact174 fact49 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact90 : SequentialSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact178 fact72 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact91 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic26 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact92 : ¬(FirstCountableTopology (sp1)) :=
  propLogic26 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact93 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp1)) :=
  propLogic26 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact94 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic25 _ _ _ Shared03.fact179 fact60 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact95 : ¬(T1Space (sp3)) :=
  propLogic24 _ _ _ fact31 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact96 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp3)) :=
  propLogic24 _ _ _ fact33 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact97 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic24 _ _ _ fact35 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact98 : ¬(TopologyByExample.KCSquare (sp3)) :=
  propLogic24 _ _ _ fact37 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact99 : ¬(T2Space (sp3)) :=
  propLogic24 _ _ _ fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact100 : ¬(CompactSpace (sp3)) :=
  propLogic24 _ _ _ fact41 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact101 : CountablyCompactSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact55 fact43 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact102 : ¬(TopologyByExample.AnticompactSpace (sp3)) :=
  propLogic26 _ _ _ Shared03.fact47 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact103 : LocallyCompactSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact61 fact87 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact104 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact51 fact49 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact105 : SequentialSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact53 fact72 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact106 : FrechetUrysohnSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact52 fact74 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact107 : ¬(FirstCountableTopology (sp3)) :=
  propLogic26 _ _ _ Shared03.fact58 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact108 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp3)) :=
  propLogic26 _ _ _ Shared03.fact62 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact109 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact54 fact60 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
private theorem fact110 : T1Space (sp7) :=
  propLogic25 _ _ _ Shared00.fact51 Shared03.fact21 («conditional_rule.sum-t1» (X := (sp8)) (Y := (CofiniteTopology ℕ)))
private theorem fact111 : T1Space (sp4) :=
  propLogic25 _ _ _ Shared03.fact191 fact110 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact112 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact39 («conditional_rule.sum-unique-sequential-limits» (X := (sp8)) (Y := (CofiniteTopology ℕ)))
private theorem fact113 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4)) :=
  propLogic24 _ _ _ fact112 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact114 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact23 («conditional_rule.sum-kc-space» (X := (sp8)) (Y := (CofiniteTopology ℕ)))
private theorem fact115 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic24 _ _ _ fact114 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact116 : ¬(TopologyByExample.KCSquare (sp7)) :=
  propLogic24 _ _ _ Shared03.fact36 («conditional_rule.sum-kc-square» (X := (sp8)) (Y := (CofiniteTopology ℕ)))
private theorem fact117 : ¬(TopologyByExample.KCSquare (sp4)) :=
  propLogic24 _ _ _ fact116 («conditional_rule.sum-kc-square» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact118 : ¬(T2Space (sp7)) :=
  propLogic24 _ _ _ Shared03.fact35 («conditional_rule.sum-t2» (X := (sp8)) (Y := (CofiniteTopology ℕ)))
private theorem fact119 : ¬(T2Space (sp4)) :=
  propLogic24 _ _ _ fact118 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact120 : ¬(CompactSpace (sp7)) :=
  propLogic26 _ _ _ Shared00.fact59 («conditional_rule.sum-compact» (X := (sp8)) (Y := (CofiniteTopology ℕ)))
private theorem fact121 : ¬(CompactSpace (sp4)) :=
  propLogic24 _ _ _ fact120 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact122 : CountablyCompactSpace (sp7) :=
  propLogic25 _ _ _ Shared00.fact65 Shared03.fact32 («conditional_rule.sum-countably-compact» (X := (sp8)) (Y := (CofiniteTopology ℕ)))
private theorem fact123 : CountablyCompactSpace (sp4) :=
  propLogic25 _ _ _ Shared03.fact181 fact122 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact124 : ¬(TopologyByExample.AnticompactSpace (sp4)) :=
  propLogic26 _ _ _ Shared02.fact70 («conditional_rule.sum-anticompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact125 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic26 _ _ _ Shared00.fact68 («conditional_rule.sum-locally-compact» (X := (sp8)) (Y := (CofiniteTopology ℕ)))
private theorem fact126 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic24 _ _ _ fact125 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact127 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic25 _ _ _ Shared00.fact58 Shared03.fact26 («conditional_rule.sum-coherent» (X := (sp8)) (Y := (CofiniteTopology ℕ)))
private theorem fact128 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic25 _ _ _ Shared03.fact174 fact127 («conditional_rule.sum-coherent» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact129 : SequentialSpace (sp7) :=
  propLogic25 _ _ _ Shared00.fact62 Shared03.fact38 («conditional_rule.sum-sequential» (X := (sp8)) (Y := (CofiniteTopology ℕ)))
private theorem fact130 : SequentialSpace (sp4) :=
  propLogic25 _ _ _ Shared03.fact178 fact129 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact131 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic26 _ _ _ Shared03.fact183 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact132 : ¬(FirstCountableTopology (sp4)) :=
  propLogic26 _ _ _ Shared03.fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact133 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic26 _ _ _ Shared02.fact87 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact134 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic25 _ _ _ Shared00.fact63 Shared03.fact31 («conditional_rule.sum-countable-tightness» (X := (sp8)) (Y := (CofiniteTopology ℕ)))
private theorem fact135 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic25 _ _ _ Shared03.fact179 fact134 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (sp7)))
private theorem fact136 : ¬(TopologyByExample.AnticompactSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact24 («conditional_rule.sum-anticompact» (X := (sp8)) (Y := (CofiniteTopology ℕ)))
private theorem fact137 : FrechetUrysohnSpace (sp7) :=
  propLogic25 _ _ _ Shared00.fact61 Shared03.fact34 («conditional_rule.sum-frechet-urysohn» (X := (sp8)) (Y := (CofiniteTopology ℕ)))
private theorem fact138 : FirstCountableTopology (sp7) :=
  propLogic25 _ _ _ Shared00.fact60 Shared03.fact33 («conditional_rule.sum-first-countable» (X := (sp8)) (Y := (CofiniteTopology ℕ)))
private theorem fact139 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact40 («conditional_rule.sum-sequentially-discrete» (X := (sp8)) (Y := (CofiniteTopology ℕ)))
private theorem fact140 : T1Space TopologyByExample.OmegaOnePlusOneDoubledEndpoint := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.t1Space
private theorem fact141 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.uniqueSequentialLimitsSpace
private theorem fact142 : ¬(TopologyByExample.CoherentSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_coherentSpace
private theorem fact143 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic3 _ _ fact142 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact144 : ¬(TopologyByExample.KCSquare TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic3 _ _ fact143 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact145 : ¬(T2Space TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic3 _ _ fact143 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact146 : CompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.compactSpace
private theorem fact147 : CountablyCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
  propLogic4 _ _ fact146 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact148 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic1 _ _ fact142 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact149 : LocallyCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.locallyCompactSpace
private theorem fact150 : ¬(SequentialSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_sequentialSpace
private theorem fact151 : ¬(FrechetUrysohnSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact152 : ¬(FirstCountableTopology TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact153 : SeqCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.seqCompactSpace
private theorem fact154 : ¬(Finite TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic3 _ _ fact148 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact155 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic7 _ _ _ fact153 fact154 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact156 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_countablyTightSpace
-- 000000001011101: sum(odd-even, telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))) ∧ (FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))) ∧ (FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)) = (fun i ↦ (23808 : Nat).testBit i.val) :=
  Core.mk_realises 23808 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_true fact8) (dec_false fact9) (dec_true fact10) (dec_true fact11) (dec_true fact12) (dec_false fact13) (dec_true fact14)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (23808 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)), inferInstance, realises13⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (TopologyByExample.Telophase)), inferInstance, ?_⟩
    exact Core.mk_realises 23808 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact10)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact14))
-- 000000001100000: sum(odd-even, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(T1Space ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CountablyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (LocallyCompactSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SequentialSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (768 : Nat).testBit i.val) :=
  Core.mk_realises 768 (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_true fact23) (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (768 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, realises14⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ × WithTopology Bool ⊤) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ?_⟩
    exact Core.mk_realises 768 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact23)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact29))
-- 000000100100001: sum(opc-arens-fort, omega-one-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) := ⟨fact32, fact34, fact36, fact38, fact40, fact42, fact44, fact45, fact46, fact50, fact51, fact52, fact53, fact56, fact61⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) = (fun i ↦ (16960 : Nat).testBit i.val) :=
  Core.mk_realises 16960 (dec_false fact32) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact42) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_true fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact56) (dec_true fact61)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16960 : Nat).testBit i.val) := by
  first
  | exact ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, realises27⟩
  | let smallEquiv := (equivShrink.{0} ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 16960 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact61))
-- 000000100111001: sum(van-douwen-space, omega-one-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(T1Space ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (SequentialSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (FrechetUrysohnSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(FirstCountableTopology ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) := ⟨fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact73, fact75, fact76, fact77, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) = (fun i ↦ (20032 : Nat).testBit i.val) :=
  Core.mk_realises 20032 (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_true fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_true fact73) (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_true fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20032 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, realises29⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 20032 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact71)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact78))
-- 000000101110001: sum(franklin-compact, omega-one-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) := ⟨fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact88, fact89, fact90, fact91, fact92, fact93, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) = (fun i ↦ (18240 : Nat).testBit i.val) :=
  Core.mk_realises 18240 (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact85) (dec_false fact86) (dec_true fact88) (dec_true fact89) (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_true fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (18240 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, realises36⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 18240 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact86)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact88)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact89)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact94))
-- 000000101111001: sum(fort-two-to-c, omega-one-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) := ⟨fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) = (fun i ↦ (20288 : Nat).testBit i.val) :=
  Core.mk_realises 20288 (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_true fact101) (dec_false fact102) (dec_true fact103) (dec_true fact104) (dec_true fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_true fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20288 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, realises37⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 20288 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact104)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact105)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact109))
-- 100000100110001: sum(franklin-compact, sum(omega-one-power, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (T1Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (CountablyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) := ⟨fact111, fact113, fact115, fact117, fact119, fact121, fact123, fact124, fact126, fact128, fact130, fact131, fact132, fact133, fact135⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (17985 : Nat).testBit i.val) :=
  Core.mk_realises 17985 (dec_true fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_true fact123) (dec_false fact124) (dec_false fact126) (dec_true fact128) (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact135)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (17985 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))), inferInstance, realises83⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FranklinCompact.Space) ⊕ ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))), inferInstance, ?_⟩
    exact Core.mk_realises 17985 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact126)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact128)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact133)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact135))
-- 100000100111101: sum(omega-one-power, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (T1Space ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSquare ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (CountablyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (SequentialSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (FrechetUrysohnSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) := ⟨fact110, fact112, fact114, fact116, fact118, fact120, fact122, fact136, fact125, fact127, fact129, fact137, fact138, fact139, fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (24129 : Nat).testBit i.val) :=
  Core.mk_realises 24129 (dec_true fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_true fact122) (dec_false fact136) (dec_false fact125) (dec_true fact127) (dec_true fact129) (dec_true fact137) (dec_true fact138) (dec_false fact139) (dec_true fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24129 : Nat).testBit i.val) := by
  first
  | exact ⟨((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)), inferInstance, realises85⟩
  | let smallEquiv := (equivShrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((ℕ → TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 24129 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact125)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr fact127)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr fact129)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact137)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact139)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr fact134))
-- 110001101000000: omega-one-plus-one-doubled-endpoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (T1Space TopologyByExample.OmegaOnePlusOneDoubledEndpoint) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(T2Space TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (CompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) ∧ (CountablyCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (LocallyCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(SequentialSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(FirstCountableTopology TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) := ⟨fact140, fact141, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact142, fact150, fact151, fact152, fact155, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow (TopologyByExample.OmegaOnePlusOneDoubledEndpoint) = (fun i ↦ (355 : Nat).testBit i.val) :=
  Core.mk_realises 355 (dec_true fact140) (dec_true fact141) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_true fact146) (dec_true fact147) (dec_false fact148) (dec_true fact149) (dec_false fact142) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact155) (dec_false fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (355 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OmegaOnePlusOneDoubledEndpoint), inferInstance, realises119⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OmegaOnePlusOneDoubledEndpoint), inferInstance, ?_⟩
    exact Core.mk_realises 355 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr fact140)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact141)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact143)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact144)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact145)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact146)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact147)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact148)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr fact152)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr fact155)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact156))
-- 111110100111101: omega-one-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (T1Space (ℕ → TopologyByExample.OmegaOne)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (TopologyByExample.KCSquare (ℕ → TopologyByExample.OmegaOne)) ∧ (T2Space (ℕ → TopologyByExample.OmegaOne)) ∧ (¬(CompactSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.AnticompactSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (SequentialSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (FrechetUrysohnSpace (ℕ → TopologyByExample.OmegaOne)) ∧ (FirstCountableTopology (ℕ → TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.OmegaOne)) := ⟨Shared00.fact51, Shared00.fact69, Shared00.fact57, Shared00.fact66, Shared00.fact56, Shared00.fact59, Shared00.fact65, Shared00.fact55, Shared00.fact68, Shared00.fact58, Shared00.fact62, Shared00.fact61, Shared00.fact60, Shared00.fact54, Shared00.fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (ℕ → TopologyByExample.OmegaOne) = (fun i ↦ (24159 : Nat).testBit i.val) :=
  Core.mk_realises 24159 (dec_true Shared00.fact51) (dec_true Shared00.fact69) (dec_true Shared00.fact57) (dec_true Shared00.fact66) (dec_true Shared00.fact56) (dec_false Shared00.fact59) (dec_true Shared00.fact65) (dec_false Shared00.fact55) (dec_false Shared00.fact68) (dec_true Shared00.fact58) (dec_true Shared00.fact62) (dec_true Shared00.fact61) (dec_true Shared00.fact60) (dec_false Shared00.fact54) (dec_true Shared00.fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24159 : Nat).testBit i.val) := by
  first
  | exact ⟨(ℕ → TopologyByExample.OmegaOne), inferInstance, realises154⟩
  | let smallEquiv := (equivShrink.{0} (ℕ → TopologyByExample.OmegaOne)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (ℕ → TopologyByExample.OmegaOne), inferInstance, ?_⟩
    exact Core.mk_realises 24159 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared00.fact51)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared00.fact69)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared00.fact57)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared00.fact66)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared00.fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact59)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact68)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared00.fact58)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared00.fact62)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared00.fact61)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared00.fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact54)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared00.fact63))
end TopologyByExample.Slices.WeakSeparation.Witnesses
