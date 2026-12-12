/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessCore
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared00
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared01
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared02
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared03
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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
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
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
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
import TopologyByExample.Theorems.SmallClasses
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
private noncomputable abbrev sp0 := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp2 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp7 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp12 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp13 := (TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp14 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp15 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp16 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp18 := (TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp19 := (TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp20 := (TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp22 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp23 := (TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp26 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))
private noncomputable abbrev sp27 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := (TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp31 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp33 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp34 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))
private noncomputable abbrev sp35 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp37 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp38 := TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp39 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp40 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp41 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp42 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp43 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp44 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp45 := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)
private noncomputable abbrev sp46 := (TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp47 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp48 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp49 := (TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp50 := (TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp51 := (TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp52 := (TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp53 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp54 := TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp55 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp56 := TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp57 := TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp58 := (CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp59 := (CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp60 := (CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp61 := (CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp62 := (TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp63 := TopologyByExample.ClosedExtension (CofiniteTopology ℕ)
private noncomputable abbrev sp64 := (ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp65 := (ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp66 := Topology.WithUpperSet TopologyByExample.OmegaOne
private noncomputable abbrev sp67 := (ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp68 := Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)
private noncomputable abbrev sp69 := TopologyByExample.CocountableTopology ℝ
private theorem fact0 : ¬(T1Space (sp15)) :=
  propLogic35 _ _ _ Shared03.fact242 («conditional_rule.sum-t1» (X := (sp68)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic35 _ _ _ Shared03.fact238 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact2 : ¬(T2Space (sp15)) :=
  propLogic35 _ _ _ Shared03.fact243 («conditional_rule.sum-t2» (X := (sp68)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact3 : PrespectralSpace (sp15) :=
  propLogic32 _ _ _ Shared03.fact221 Shared03.fact624 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact4 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic35 _ _ _ Shared03.fact244 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact5 : ¬(BaireSpace (sp15)) :=
  propLogic29 _ _ _ Shared03.fact614 («conditional_rule.sum-baire» (X := (sp68)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact6 : TopologyByExample.TDSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact241 Shared03.fact643 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact7 : ¬(T1Space (sp42)) :=
  propLogic28 _ _ _ Shared03.fact242 («conditional_rule.sum-t1» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact8 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic38 _ _ _ Shared03.fact641 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact9 : ¬(T2Space (sp42)) :=
  propLogic38 _ _ _ Shared03.fact649 («conditional_rule.sum-t2» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact10 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact233 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact11 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic38 _ _ _ Shared03.fact189 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact12 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic38 _ _ _ Shared03.fact190 («conditional_rule.sum-sober» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact13 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic38 _ _ _ Shared03.fact610 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact14 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic38 _ _ _ Shared03.fact179 («conditional_rule.sum-scott» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact15 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic38 _ _ _ Shared03.fact96 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic38 _ _ _ Shared03.fact95 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact17 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact229 Shared03.fact135 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact18 : CompactSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact220 Shared03.fact620 («conditional_rule.sum-compact» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact19 : LocallyCompactSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact228 Shared03.fact134 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact20 : PrespectralSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact221 Shared03.fact133 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact21 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact219 Shared02.fact6 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact22 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact224 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact23 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic38 _ _ _ Shared03.fact652 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact24 : ¬(Finite (sp42)) :=
  propLogic38 _ _ _ Shared03.fact639 («conditional_rule.sum-finite» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact25 : Countable (sp42) :=
  propLogic64 _ _ _ Shared03.fact232 Shared03.fact147 («conditional_rule.sum-countable» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact26 : ¬(FirstCountableTopology (sp42)) :=
  propLogic38 _ _ _ Shared03.fact161 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact27 : ¬(SecondCountableTopology (sp42)) :=
  propLogic38 _ _ _ Shared03.fact184 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact28 : ¬(BaireSpace (sp42)) :=
  propLogic38 _ _ _ Shared03.fact613 («conditional_rule.sum-baire» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact29 : T0Space (sp42) :=
  propLogic64 _ _ _ Shared03.fact230 Shared03.fact202 («conditional_rule.sum-t0» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact30 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic41 _ _ _ Shared02.fact1270 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact31 : ¬(T1Space (sp13)) :=
  propLogic43 _ _ _ Shared03.fact759 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic43 _ _ _ Shared03.fact745 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact33 : ¬(T2Space (sp13)) :=
  propLogic43 _ _ _ Shared03.fact761 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact34 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic43 _ _ _ Shared03.fact735 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact35 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic43 _ _ _ Shared03.fact762 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact36 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic43 _ _ _ Shared03.fact753 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact37 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic41 _ _ _ Shared00.fact961 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact38 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic43 _ _ _ Shared03.fact749 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact39 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic41 _ _ _ Shared00.fact963 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact40 : TopologyByExample.CSpace (sp13) :=
  propLogic45 _ _ _ Shared02.fact1249 Shared03.fact719 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact41 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic45 _ _ _ Shared02.fact1251 Shared03.fact730 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact42 : ¬(CompactSpace (sp13)) :=
  propLogic41 _ _ _ Shared00.fact965 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact43 : LocallyCompactSpace (sp13) :=
  propLogic45 _ _ _ Shared02.fact1250 Shared03.fact746 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact44 : ¬(PrespectralSpace (sp13)) :=
  propLogic41 _ _ _ Shared00.fact962 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact45 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic43 _ _ _ Shared03.fact720 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact46 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic43 _ _ _ Shared03.fact748 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic43 _ _ _ Shared03.fact769 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact48 : ¬(Finite (sp13)) :=
  propLogic43 _ _ _ Shared03.fact738 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact49 : ¬(Countable (sp13)) :=
  propLogic43 _ _ _ Shared03.fact733 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact50 : FirstCountableTopology (sp13) :=
  propLogic45 _ _ _ Shared03.fact575 Shared03.fact741 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact51 : ¬(SecondCountableTopology (sp13)) :=
  propLogic43 _ _ _ Shared03.fact751 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact52 : ¬(BaireSpace (sp13)) :=
  propLogic41 _ _ _ Shared02.fact1235 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact53 : T0Space (sp13) :=
  propLogic45 _ _ _ Shared03.fact588 Shared03.fact757 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact54 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic31 _ _ fact30 («conditional_rule.open-extension-t-d» (X := (sp13)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition55 : Nonempty TopologyByExample.RealScottSpace := by
  have h113 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty (sp13) := by
  have h114 : Nonempty TopologyByExample.RealScottSpace := condition55
  let : Nonempty TopologyByExample.RealScottSpace := h114
  have h112 : Nonempty (sp13) := inferInstance
  exact h112
private theorem fact57 : ¬(T1Space (sp2)) :=
  have _h115 : Nonempty (sp13) := condition56
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp13)))
private theorem fact58 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h118 : Nonempty (sp13) := condition56
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp13)))
private theorem fact59 : ¬(T2Space (sp2)) :=
  have _h121 : Nonempty (sp13) := condition56
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp13)))
private theorem fact60 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic31 _ _ fact34 («conditional_rule.open-extension-d-space» (X := (sp13)))
private theorem fact61 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic31 _ _ fact35 («conditional_rule.open-extension-well-filtered» (X := (sp13)))
private theorem fact62 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic31 _ _ fact36 («conditional_rule.open-extension-sober» (X := (sp13)))
private theorem fact63 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic31 _ _ fact37 («conditional_rule.open-extension-alexandrov» (X := (sp13)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic31 _ _ fact38 («conditional_rule.open-extension-scott» (X := (sp13)))
private theorem fact65 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic31 _ _ fact39 («conditional_rule.open-extension-b-space» (X := (sp13)))
private theorem fact66 : TopologyByExample.CSpace (sp2) :=
  propLogic33 _ _ fact40 («conditional_rule.open-extension-c-space» (X := (sp13)))
private theorem fact67 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic33 _ _ fact41 («conditional_rule.open-extension-core-compact» (X := (sp13)))
private theorem fact68 : CompactSpace (sp2) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp13)))
private theorem fact69 : LocallyCompactSpace (sp2) :=
  propLogic33 _ _ fact43 («conditional_rule.open-extension-locally-compact» (X := (sp13)))
private theorem fact70 : ¬(PrespectralSpace (sp2)) :=
  propLogic31 _ _ fact44 («conditional_rule.open-extension-compact-open-basis» (X := (sp13)))
private theorem fact71 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic31 _ _ fact45 («conditional_rule.open-extension-coherent» (X := (sp13)))
private theorem fact72 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic31 _ _ fact46 («conditional_rule.open-extension-noetherian» (X := (sp13)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h150 : Nonempty (sp13) := condition56
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp13)))
private theorem fact74 : ¬(Finite (sp2)) :=
  propLogic31 _ _ fact48 («conditional_rule.open-extension-finite» (X := (sp13)))
private theorem fact75 : ¬(Countable (sp2)) :=
  propLogic31 _ _ fact49 («conditional_rule.open-extension-countable» (X := (sp13)))
private theorem fact76 : FirstCountableTopology (sp2) :=
  propLogic33 _ _ fact50 («conditional_rule.open-extension-first-countable» (X := (sp13)))
private theorem fact77 : ¬(SecondCountableTopology (sp2)) :=
  propLogic31 _ _ fact51 («conditional_rule.open-extension-second-countable» (X := (sp13)))
private theorem fact78 : ¬(BaireSpace (sp2)) :=
  propLogic31 _ _ fact52 («conditional_rule.open-extension-baire» (X := (sp13)))
private theorem fact79 : T0Space (sp2) :=
  propLogic33 _ _ fact53 («conditional_rule.open-extension-t0» (X := (sp13)))
private theorem fact80 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic35 _ _ _ Shared02.fact1391 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact81 : ¬(T1Space (sp7)) :=
  propLogic29 _ _ _ Shared02.fact871 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact82 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic29 _ _ _ Shared02.fact863 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact83 : ¬(T2Space (sp7)) :=
  propLogic29 _ _ _ Shared02.fact872 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact84 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic29 _ _ _ Shared02.fact859 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact85 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic29 _ _ _ Shared02.fact873 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact86 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic29 _ _ _ Shared02.fact867 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact87 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic35 _ _ _ Shared01.fact1198 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact88 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic29 _ _ _ Shared02.fact865 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact89 : TopologyByExample.BSpace (sp7) :=
  propLogic32 _ _ _ Shared01.fact1201 Shared02.fact845 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact90 : TopologyByExample.CSpace (sp7) :=
  propLogic32 _ _ _ Shared01.fact1205 Shared02.fact850 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact91 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic32 _ _ _ Shared02.fact1376 Shared02.fact857 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact92 : CompactSpace (sp7) :=
  propLogic32 _ _ _ Shared02.fact1373 Shared02.fact854 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact93 : LocallyCompactSpace (sp7) :=
  propLogic32 _ _ _ Shared02.fact1384 Shared02.fact864 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact94 : PrespectralSpace (sp7) :=
  propLogic32 _ _ _ Shared01.fact1210 Shared02.fact856 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact95 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic35 _ _ _ Shared02.fact1371 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact96 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic35 _ _ _ Shared02.fact1386 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact97 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic29 _ _ _ Shared02.fact874 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact98 : ¬(Finite (sp7)) :=
  propLogic29 _ _ _ Shared02.fact860 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact99 : ¬(Countable (sp7)) :=
  propLogic29 _ _ _ Shared02.fact858 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact100 : FirstCountableTopology (sp7) :=
  propLogic32 _ _ _ Shared01.fact1215 Shared02.fact862 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact101 : ¬(SecondCountableTopology (sp7)) :=
  propLogic29 _ _ _ Shared02.fact866 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact102 : ¬(BaireSpace (sp7)) :=
  propLogic29 _ _ _ Shared02.fact848 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact103 : T0Space (sp7) :=
  propLogic32 _ _ _ Shared02.fact1393 Shared02.fact870 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact104 : TopologyByExample.TDSpace (sp23) :=
  propLogic45 _ _ _ Shared02.fact823 Shared02.fact869 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact105 : ¬(T1Space (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1007 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact106 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact993 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact107 : ¬(T2Space (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1009 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact108 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic43 _ _ _ Shared02.fact859 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact109 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic43 _ _ _ Shared02.fact873 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact110 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic43 _ _ _ Shared02.fact867 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact111 : AlexandrovDiscrete (sp23) :=
  propLogic45 _ _ _ Shared03.fact969 Shared02.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact112 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic43 _ _ _ Shared02.fact865 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact113 : TopologyByExample.BSpace (sp23) :=
  propLogic45 _ _ _ Shared03.fact970 Shared02.fact845 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact114 : TopologyByExample.CSpace (sp23) :=
  propLogic45 _ _ _ Shared03.fact977 Shared02.fact850 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact115 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic45 _ _ _ Shared03.fact985 Shared02.fact857 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact116 : CompactSpace (sp23) :=
  propLogic45 _ _ _ Shared03.fact1317 Shared02.fact854 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact117 : LocallyCompactSpace (sp23) :=
  propLogic45 _ _ _ Shared03.fact984 Shared02.fact864 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact118 : PrespectralSpace (sp23) :=
  propLogic45 _ _ _ Shared03.fact982 Shared02.fact856 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact119 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact979 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact120 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic41 _ _ _ Shared02.fact816 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact121 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1015 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact122 : ¬(Finite (sp23)) :=
  propLogic41 _ _ _ Shared02.fact811 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact123 : ¬(Countable (sp23)) :=
  propLogic43 _ _ _ Shared02.fact858 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact124 : FirstCountableTopology (sp23) :=
  propLogic45 _ _ _ Shared03.fact991 Shared02.fact862 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact125 : ¬(SecondCountableTopology (sp23)) :=
  propLogic43 _ _ _ Shared02.fact866 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact126 : ¬(BaireSpace (sp23)) :=
  propLogic43 _ _ _ Shared02.fact848 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact127 : T0Space (sp23) :=
  propLogic45 _ _ _ Shared03.fact999 Shared02.fact870 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact128 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic35 _ _ _ Shared02.fact1270 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact129 : ¬(T1Space (sp46)) :=
  propLogic29 _ _ _ Shared03.fact758 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact130 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact744 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact131 : ¬(T2Space (sp46)) :=
  propLogic29 _ _ _ Shared03.fact760 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact132 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact734 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact133 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact743 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact134 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact752 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact135 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic35 _ _ _ Shared00.fact961 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact136 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact736 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact137 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic35 _ _ _ Shared00.fact963 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact138 : TopologyByExample.CSpace (sp46) :=
  propLogic32 _ _ _ Shared02.fact1249 Shared03.fact718 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact139 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic32 _ _ _ Shared02.fact1251 Shared03.fact729 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact140 : ¬(CompactSpace (sp46)) :=
  propLogic35 _ _ _ Shared00.fact965 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact141 : LocallyCompactSpace (sp46) :=
  propLogic32 _ _ _ Shared02.fact1250 Shared03.fact728 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact142 : ¬(PrespectralSpace (sp46)) :=
  propLogic35 _ _ _ Shared00.fact962 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact143 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic32 _ _ _ Shared03.fact563 Shared02.fact286 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact144 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic35 _ _ _ Shared00.fact968 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact145 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic29 _ _ _ Shared03.fact768 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact146 : ¬(Finite (sp46)) :=
  propLogic29 _ _ _ Shared03.fact737 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact147 : ¬(Countable (sp46)) :=
  propLogic29 _ _ _ Shared03.fact732 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact148 : FirstCountableTopology (sp46) :=
  propLogic32 _ _ _ Shared03.fact575 Shared03.fact739 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact149 : ¬(SecondCountableTopology (sp46)) :=
  propLogic29 _ _ _ Shared03.fact750 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact150 : ¬(BaireSpace (sp46)) :=
  propLogic35 _ _ _ Shared02.fact1235 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact151 : T0Space (sp46) :=
  propLogic32 _ _ _ Shared03.fact588 Shared03.fact742 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact152 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic31 _ _ fact128 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition153 : Nonempty (sp46) := by
  have h312 : Nonempty TopologyByExample.RealScottSpace := condition55
  let : Nonempty TopologyByExample.RealScottSpace := h312
  have h311 : Nonempty (sp46) := inferInstance
  exact h311
private theorem fact154 : ¬(T1Space (sp25)) :=
  have _h313 : Nonempty (sp46) := condition153
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact155 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h316 : Nonempty (sp46) := condition153
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact156 : ¬(T2Space (sp25)) :=
  have _h319 : Nonempty (sp46) := condition153
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact157 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic31 _ _ fact132 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact158 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic31 _ _ fact133 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact159 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic31 _ _ fact134 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact160 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic31 _ _ fact135 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact161 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic31 _ _ fact136 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact162 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic31 _ _ fact137 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact163 : TopologyByExample.CSpace (sp25) :=
  propLogic33 _ _ fact138 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact164 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic33 _ _ fact139 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact165 : CompactSpace (sp25) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact166 : LocallyCompactSpace (sp25) :=
  propLogic33 _ _ fact141 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact167 : ¬(PrespectralSpace (sp25)) :=
  propLogic31 _ _ fact142 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact168 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic33 _ _ fact143 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact169 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic31 _ _ fact144 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact170 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h348 : Nonempty (sp46) := condition153
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact171 : ¬(Finite (sp25)) :=
  propLogic31 _ _ fact146 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact172 : ¬(Countable (sp25)) :=
  propLogic31 _ _ fact147 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact173 : FirstCountableTopology (sp25) :=
  propLogic33 _ _ fact148 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact174 : ¬(SecondCountableTopology (sp25)) :=
  propLogic31 _ _ fact149 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact175 : ¬(BaireSpace (sp25)) :=
  propLogic31 _ _ fact150 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact176 : T0Space (sp25) :=
  propLogic33 _ _ fact151 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact177 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact178 : ¬(T1Space (sp22)) :=
  propLogic41 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact179 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact180 : ¬(T2Space (sp22)) :=
  propLogic41 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact181 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic43 _ _ _ Shared02.fact859 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact182 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic43 _ _ _ Shared02.fact873 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact183 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic43 _ _ _ Shared02.fact867 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact184 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic41 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact185 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic43 _ _ _ Shared02.fact865 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact186 : TopologyByExample.BSpace (sp22) :=
  propLogic45 _ _ _ Shared03.fact122 Shared02.fact845 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact187 : TopologyByExample.CSpace (sp22) :=
  propLogic45 _ _ _ Shared03.fact123 Shared02.fact850 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact188 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic45 _ _ _ Shared03.fact125 Shared02.fact857 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact189 : CompactSpace (sp22) :=
  propLogic45 _ _ _ Shared03.fact621 Shared02.fact854 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact190 : LocallyCompactSpace (sp22) :=
  propLogic45 _ _ _ Shared03.fact124 Shared02.fact864 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact191 : PrespectralSpace (sp22) :=
  propLogic45 _ _ _ Shared03.fact623 Shared02.fact856 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact192 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic45 _ _ _ Shared03.fact1181 Shared02.fact852 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact193 : TopologicalSpace.NoetherianSpace (sp22) :=
  propLogic45 _ _ _ Shared03.fact617 Shared02.fact851 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact194 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic41 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact195 : ¬(Finite (sp22)) :=
  propLogic41 _ _ _ Shared03.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact196 : ¬(Countable (sp22)) :=
  propLogic43 _ _ _ Shared02.fact858 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact197 : FirstCountableTopology (sp22) :=
  propLogic45 _ _ _ Shared03.fact1045 Shared02.fact862 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact198 : ¬(SecondCountableTopology (sp22)) :=
  propLogic43 _ _ _ Shared02.fact866 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact199 : ¬(BaireSpace (sp22)) :=
  propLogic43 _ _ _ Shared02.fact848 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact200 : T0Space (sp22) :=
  propLogic45 _ _ _ Shared03.fact90 Shared02.fact870 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact201 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic41 _ _ _ Shared02.fact1270 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact202 : ¬(T1Space (sp18)) :=
  propLogic43 _ _ _ Shared01.fact634 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact203 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic43 _ _ _ Shared01.fact620 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact204 : ¬(T2Space (sp18)) :=
  propLogic43 _ _ _ Shared01.fact636 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact205 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic43 _ _ _ Shared01.fact614 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact206 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic43 _ _ _ Shared01.fact637 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact207 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic43 _ _ _ Shared01.fact627 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact208 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic41 _ _ _ Shared00.fact961 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact209 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic43 _ _ _ Shared02.fact1349 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact210 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic41 _ _ _ Shared00.fact963 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact211 : TopologyByExample.CSpace (sp18) :=
  propLogic45 _ _ _ Shared02.fact1249 Shared02.fact1319 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact212 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic45 _ _ _ Shared02.fact1251 Shared02.fact1338 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact213 : ¬(CompactSpace (sp18)) :=
  propLogic41 _ _ _ Shared00.fact965 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact214 : LocallyCompactSpace (sp18) :=
  propLogic45 _ _ _ Shared02.fact1250 Shared02.fact1346 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact215 : ¬(PrespectralSpace (sp18)) :=
  propLogic41 _ _ _ Shared00.fact962 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact216 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic43 _ _ _ Shared02.fact1324 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition217 : Nonempty (sp68) := by
  have h445 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h446 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h445
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h446
  have h444 : Nonempty (sp68) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h445
    let h_nonempty := h446
    exact (inferInstance))
  exact h444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition218 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h448 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h448
private theorem fact219 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h447 : Nonempty (sp68) := condition217
  have _h449 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition218
  propLogic28 _ _ _ Shared03.fact224 («conditional_rule.product-noetherian» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact220 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic43 _ _ _ fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact221 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic43 _ _ _ Shared01.fact645 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact222 : ¬(Finite (sp43)) :=
  have _h456 : Nonempty (sp68) := condition217
  have _h457 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition218
  propLogic28 _ _ _ Shared03.fact235 («conditional_rule.product-finite» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact223 : ¬(Finite (sp18)) :=
  propLogic43 _ _ _ fact222 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact224 : ¬(Countable (sp18)) :=
  propLogic41 _ _ _ Shared00.fact960 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact225 : FirstCountableTopology (sp18) :=
  propLogic45 _ _ _ Shared03.fact575 Shared02.fact1344 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact226 : SecondCountableTopology (sp18) :=
  propLogic45 _ _ _ Shared03.fact574 Shared02.fact1353 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact227 : ¬(BaireSpace (sp18)) :=
  propLogic41 _ _ _ Shared02.fact1235 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact228 : T0Space (sp18) :=
  propLogic45 _ _ _ Shared03.fact588 Shared02.fact1358 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp43)))
private theorem fact229 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic31 _ _ fact201 («conditional_rule.open-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition230 : Nonempty (sp18) := by
  have h474 : Nonempty TopologyByExample.RealScottSpace := condition55
  let : Nonempty TopologyByExample.RealScottSpace := h474
  have h473 : Nonempty (sp18) := inferInstance
  exact h473
private theorem fact231 : ¬(T1Space (sp8)) :=
  have _h475 : Nonempty (sp18) := condition230
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp18)))
private theorem fact232 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h478 : Nonempty (sp18) := condition230
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp18)))
private theorem fact233 : ¬(T2Space (sp8)) :=
  have _h481 : Nonempty (sp18) := condition230
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp18)))
private theorem fact234 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic31 _ _ fact205 («conditional_rule.open-extension-d-space» (X := (sp18)))
private theorem fact235 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic31 _ _ fact206 («conditional_rule.open-extension-well-filtered» (X := (sp18)))
private theorem fact236 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic31 _ _ fact207 («conditional_rule.open-extension-sober» (X := (sp18)))
private theorem fact237 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic31 _ _ fact208 («conditional_rule.open-extension-alexandrov» (X := (sp18)))
private theorem fact238 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic31 _ _ fact209 («conditional_rule.open-extension-scott» (X := (sp18)))
private theorem fact239 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic31 _ _ fact210 («conditional_rule.open-extension-b-space» (X := (sp18)))
private theorem fact240 : TopologyByExample.CSpace (sp8) :=
  propLogic33 _ _ fact211 («conditional_rule.open-extension-c-space» (X := (sp18)))
private theorem fact241 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic33 _ _ fact212 («conditional_rule.open-extension-core-compact» (X := (sp18)))
private theorem fact242 : CompactSpace (sp8) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp18)))
private theorem fact243 : LocallyCompactSpace (sp8) :=
  propLogic33 _ _ fact214 («conditional_rule.open-extension-locally-compact» (X := (sp18)))
private theorem fact244 : ¬(PrespectralSpace (sp8)) :=
  propLogic31 _ _ fact215 («conditional_rule.open-extension-compact-open-basis» (X := (sp18)))
private theorem fact245 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic31 _ _ fact216 («conditional_rule.open-extension-coherent» (X := (sp18)))
private theorem fact246 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic31 _ _ fact220 («conditional_rule.open-extension-noetherian» (X := (sp18)))
private theorem fact247 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h510 : Nonempty (sp18) := condition230
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact248 : ¬(Finite (sp8)) :=
  propLogic31 _ _ fact223 («conditional_rule.open-extension-finite» (X := (sp18)))
private theorem fact249 : ¬(Countable (sp8)) :=
  propLogic31 _ _ fact224 («conditional_rule.open-extension-countable» (X := (sp18)))
private theorem fact250 : FirstCountableTopology (sp8) :=
  propLogic33 _ _ fact225 («conditional_rule.open-extension-first-countable» (X := (sp18)))
private theorem fact251 : SecondCountableTopology (sp8) :=
  propLogic33 _ _ fact226 («conditional_rule.open-extension-second-countable» (X := (sp18)))
private theorem fact252 : ¬(BaireSpace (sp8)) :=
  propLogic31 _ _ fact227 («conditional_rule.open-extension-baire» (X := (sp18)))
private theorem fact253 : T0Space (sp8) :=
  propLogic33 _ _ fact228 («conditional_rule.open-extension-t0» (X := (sp18)))
private theorem fact254 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic41 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact255 : ¬(T1Space (sp27)) :=
  propLogic41 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact256 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic41 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact257 : ¬(T2Space (sp27)) :=
  propLogic41 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact258 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic43 _ _ _ Shared03.fact678 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact259 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic43 _ _ _ Shared03.fact704 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact260 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic43 _ _ _ Shared03.fact696 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact261 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic41 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact262 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic43 _ _ _ Shared03.fact691 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact263 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic43 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact264 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic43 _ _ _ Shared03.fact665 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact265 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic45 _ _ _ Shared03.fact125 Shared03.fact675 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact266 : CompactSpace (sp27) :=
  propLogic45 _ _ _ Shared03.fact621 Shared03.fact669 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact267 : LocallyCompactSpace (sp27) :=
  propLogic45 _ _ _ Shared03.fact124 Shared03.fact687 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact268 : PrespectralSpace (sp27) :=
  propLogic45 _ _ _ Shared03.fact623 Shared03.fact672 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact269 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic43 _ _ _ Shared03.fact667 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact270 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic43 _ _ _ Shared03.fact689 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact271 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic41 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact272 : ¬(Finite (sp27)) :=
  propLogic41 _ _ _ Shared03.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact273 : ¬(Countable (sp27)) :=
  propLogic43 _ _ _ Shared03.fact677 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact274 : FirstCountableTopology (sp27) :=
  propLogic45 _ _ _ Shared03.fact1045 Shared03.fact684 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact275 : SecondCountableTopology (sp27) :=
  propLogic45 _ _ _ Shared03.fact1044 Shared03.fact693 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact276 : ¬(BaireSpace (sp27)) :=
  propLogic43 _ _ _ Shared03.fact664 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact277 : T0Space (sp27) :=
  propLogic45 _ _ _ Shared03.fact90 Shared03.fact700 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact278 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic41 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact279 : ¬(T1Space (sp33)) :=
  propLogic41 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact280 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic41 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact281 : ¬(T2Space (sp33)) :=
  propLogic41 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact282 : TopologyByExample.DSpace (sp33) :=
  propLogic45 _ _ _ Shared03.fact1023 Shared02.fact638 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact283 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact660 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact284 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact652 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact285 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic41 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact286 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact648 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact287 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact628 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact288 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact632 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact289 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic45 _ _ _ Shared03.fact125 Shared00.fact708 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact290 : CompactSpace (sp33) :=
  propLogic45 _ _ _ Shared03.fact621 Shared00.fact702 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact291 : LocallyCompactSpace (sp33) :=
  propLogic45 _ _ _ Shared03.fact124 Shared00.fact722 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact292 : PrespectralSpace (sp33) :=
  propLogic45 _ _ _ Shared03.fact623 Shared00.fact705 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact293 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact634 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact294 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact646 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact295 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact296 : ¬(Finite (sp33)) :=
  propLogic41 _ _ _ Shared03.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact297 : ¬(Countable (sp33)) :=
  propLogic43 _ _ _ Shared02.fact636 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact298 : FirstCountableTopology (sp33) :=
  propLogic45 _ _ _ Shared03.fact1045 Shared02.fact642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact299 : SecondCountableTopology (sp33) :=
  propLogic45 _ _ _ Shared03.fact1044 Shared02.fact650 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact300 : ¬(BaireSpace (sp33)) :=
  propLogic43 _ _ _ Shared02.fact630 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact301 : T0Space (sp33) :=
  propLogic45 _ _ _ Shared03.fact90 Shared02.fact656 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact302 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic33 _ _ Shared00.fact708 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact303 : CompactSpace (sp38) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact304 : LocallyCompactSpace (sp38) :=
  propLogic33 _ _ Shared00.fact722 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact305 : PrespectralSpace (sp38) :=
  propLogic33 _ _ Shared00.fact705 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact306 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic35 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact307 : ¬(T1Space (sp39)) :=
  propLogic35 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact308 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic35 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact309 : ¬(T2Space (sp39)) :=
  propLogic35 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact310 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic35 _ _ _ Shared03.fact153 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact311 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic29 _ _ _ fact310 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact312 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic35 _ _ _ Shared03.fact694 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact313 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic29 _ _ _ fact312 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact314 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic35 _ _ _ Shared03.fact695 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact315 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic29 _ _ _ fact314 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact316 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic35 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact317 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic29 _ _ _ Shared03.fact919 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact318 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic29 _ _ _ fact317 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact319 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic29 _ _ _ Shared03.fact891 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact320 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic29 _ _ _ fact319 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact321 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic29 _ _ _ Shared03.fact896 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact322 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic29 _ _ _ fact321 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact323 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic32 _ _ _ Shared03.fact138 Shared03.fact912 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact324 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic32 _ _ _ Shared03.fact125 fact323 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact325 : ¬(CompactSpace (sp62)) :=
  propLogic29 _ _ _ Shared03.fact904 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact326 : ¬(CompactSpace (sp39)) :=
  propLogic29 _ _ _ fact325 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact327 : LocallyCompactSpace (sp62) :=
  propLogic32 _ _ _ Shared03.fact137 Shared03.fact917 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact328 : LocallyCompactSpace (sp39) :=
  propLogic32 _ _ _ Shared03.fact124 fact327 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact329 : PrespectralSpace (sp62) :=
  propLogic32 _ _ _ Shared03.fact671 Shared03.fact910 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact330 : PrespectralSpace (sp39) :=
  propLogic32 _ _ _ Shared03.fact623 fact329 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact331 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic32 _ _ _ Shared01.fact1240 Shared03.fact901 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact332 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic32 _ _ _ Shared03.fact1181 fact331 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact333 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic29 _ _ _ Shared03.fact918 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact334 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic29 _ _ _ fact333 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact335 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic35 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact336 : ¬(Finite (sp39)) :=
  propLogic35 _ _ _ Shared03.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact337 : ¬(Countable (sp62)) :=
  propLogic29 _ _ _ Shared03.fact913 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact338 : ¬(Countable (sp39)) :=
  propLogic29 _ _ _ fact337 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact339 : FirstCountableTopology (sp62) :=
  propLogic32 _ _ _ Shared03.fact683 Shared03.fact916 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact340 : FirstCountableTopology (sp39) :=
  propLogic32 _ _ _ Shared03.fact1045 fact339 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact341 : SecondCountableTopology (sp62) :=
  propLogic32 _ _ _ Shared03.fact692 Shared03.fact920 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact342 : SecondCountableTopology (sp39) :=
  propLogic32 _ _ _ Shared03.fact1044 fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact343 : ¬(BaireSpace (sp62)) :=
  propLogic35 _ _ _ Shared03.fact663 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact344 : ¬(BaireSpace (sp39)) :=
  propLogic29 _ _ _ fact343 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact345 : T0Space (sp62) :=
  propLogic32 _ _ _ Shared03.fact203 Shared03.fact926 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact346 : T0Space (sp39) :=
  propLogic32 _ _ _ Shared03.fact90 fact345 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact347 : TopologyByExample.TDSpace (sp62) :=
  propLogic32 _ _ _ Shared03.fact644 Shared03.fact925 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact348 : ¬(T1Space (sp62)) :=
  propLogic35 _ _ _ Shared03.fact646 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact349 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic35 _ _ _ Shared02.fact1035 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact350 : ¬(T2Space (sp62)) :=
  propLogic35 _ _ _ Shared02.fact1051 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact351 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic29 _ _ _ Shared03.fact890 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact352 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic35 _ _ _ Shared02.fact1055 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact353 : ¬(Finite (sp62)) :=
  propLogic35 _ _ _ Shared02.fact1030 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact354 : TopologyByExample.TDSpace (sp67) :=
  propLogic32 _ _ _ Shared03.fact10 Shared03.fact644 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact355 : ¬(T1Space (sp67)) :=
  propLogic29 _ _ _ Shared03.fact646 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact356 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic29 _ _ _ Shared02.fact1035 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact357 : ¬(T2Space (sp67)) :=
  propLogic29 _ _ _ Shared02.fact1051 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact358 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact153 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact359 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact694 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact360 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact695 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact361 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic35 _ _ _ Shared03.fact5 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact362 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic35 _ _ _ Shared03.fact42 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact363 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic35 _ _ _ Shared03.fact12 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact364 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic35 _ _ _ Shared03.fact11 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact365 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic32 _ _ _ Shared03.fact29 Shared03.fact138 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact366 : CompactSpace (sp67) :=
  propLogic32 _ _ _ Shared03.fact21 Shared03.fact637 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact367 : LocallyCompactSpace (sp67) :=
  propLogic32 _ _ _ Shared03.fact27 Shared03.fact137 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact368 : PrespectralSpace (sp67) :=
  propLogic32 _ _ _ Shared03.fact28 Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact369 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic32 _ _ _ Shared03.fact18 Shared01.fact1240 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact370 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic35 _ _ _ Shared03.fact41 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact371 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic29 _ _ _ Shared02.fact1055 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact372 : ¬(Finite (sp67)) :=
  propLogic35 _ _ _ Shared03.fact32 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact373 : ¬(Countable (sp67)) :=
  propLogic35 _ _ _ Shared03.fact30 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact374 : FirstCountableTopology (sp67) :=
  propLogic32 _ _ _ Shared03.fact36 Shared03.fact683 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact375 : SecondCountableTopology (sp67) :=
  propLogic32 _ _ _ Shared03.fact40 Shared03.fact692 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact376 : ¬(BaireSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact663 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact377 : T0Space (sp67) :=
  propLogic32 _ _ _ Shared03.fact39 Shared03.fact203 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact378 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic28 _ _ _ Shared01.fact1193 («conditional_rule.sum-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact379 : ¬(T1Space (sp0)) :=
  propLogic28 _ _ _ Shared01.fact1195 («conditional_rule.sum-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact380 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic28 _ _ _ Shared01.fact1189 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact381 : ¬(T2Space (sp0)) :=
  propLogic28 _ _ _ Shared01.fact1196 («conditional_rule.sum-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact382 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic38 _ _ _ Shared02.fact1340 («conditional_rule.sum-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact383 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic38 _ _ _ Shared02.fact1360 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact384 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic38 _ _ _ Shared02.fact1355 («conditional_rule.sum-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact385 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic28 _ _ _ Shared01.fact1178 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact386 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic38 _ _ _ Shared02.fact1350 («conditional_rule.sum-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact387 : TopologyByExample.BSpace (sp0) :=
  propLogic64 _ _ _ Shared01.fact1179 Shared02.fact1315 («conditional_rule.sum-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact388 : TopologyByExample.CSpace (sp0) :=
  propLogic64 _ _ _ Shared01.fact1180 Shared02.fact1320 («conditional_rule.sum-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact389 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic64 _ _ _ Shared01.fact1185 Shared02.fact1339 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact390 : ¬(CompactSpace (sp0)) :=
  propLogic28 _ _ _ Shared01.fact1183 («conditional_rule.sum-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact391 : LocallyCompactSpace (sp0) :=
  propLogic64 _ _ _ Shared01.fact1190 Shared02.fact1347 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact392 : PrespectralSpace (sp0) :=
  propLogic64 _ _ _ Shared01.fact1184 Shared02.fact1333 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact393 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic38 _ _ _ Shared02.fact1325 («conditional_rule.sum-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact394 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic28 _ _ _ Shared01.fact1191 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact395 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic28 _ _ _ Shared01.fact1197 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact396 : ¬(Finite (sp0)) :=
  propLogic28 _ _ _ Shared01.fact1187 («conditional_rule.sum-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact397 : Countable (sp20) :=
  propLogic45 _ _ _ Shared03.fact148 Shared01.fact612 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact398 : Countable (sp0) :=
  propLogic64 _ _ _ Shared01.fact1186 fact397 («conditional_rule.sum-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact399 : FirstCountableTopology (sp0) :=
  propLogic64 _ _ _ Shared01.fact1188 Shared02.fact1345 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact400 : SecondCountableTopology (sp0) :=
  propLogic64 _ _ _ Shared01.fact1192 Shared02.fact1354 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact401 : ¬(BaireSpace (sp0)) :=
  propLogic38 _ _ _ Shared02.fact1316 («conditional_rule.sum-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact402 : T0Space (sp0) :=
  propLogic64 _ _ _ Shared01.fact1194 Shared02.fact1359 («conditional_rule.sum-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact403 : TopologyByExample.TDSpace (sp20) :=
  propLogic45 _ _ _ Shared03.fact644 Shared01.fact631 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact404 : TopologyByExample.TDSpace (sp5) :=
  propLogic32 _ _ _ Shared03.fact954 fact403 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact405 : ¬(T1Space (sp5)) :=
  propLogic35 _ _ _ Shared03.fact959 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact406 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic35 _ _ _ Shared03.fact946 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact407 : ¬(T2Space (sp5)) :=
  propLogic35 _ _ _ Shared03.fact964 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact408 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic29 _ _ _ Shared02.fact1340 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact409 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic29 _ _ _ Shared02.fact1360 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact410 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic29 _ _ _ Shared02.fact1355 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact411 : AlexandrovDiscrete (sp43) :=
  propLogic13 _ _ _ Shared03.fact215 Shared03.fact129 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact412 : AlexandrovDiscrete (sp20) :=
  propLogic45 _ _ _ Shared03.fact136 fact411 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact413 : AlexandrovDiscrete (sp5) :=
  propLogic32 _ _ _ Shared03.fact126 fact412 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact414 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic29 _ _ _ Shared02.fact1350 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact415 : TopologyByExample.BSpace (sp5) :=
  propLogic32 _ _ _ Shared03.fact928 Shared02.fact1315 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact416 : TopologyByExample.CSpace (sp5) :=
  propLogic32 _ _ _ Shared03.fact932 Shared02.fact1320 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact417 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic32 _ _ _ Shared03.fact128 Shared02.fact1339 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact418 : ¬(CompactSpace (sp5)) :=
  propLogic35 _ _ _ Shared03.fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact419 : LocallyCompactSpace (sp5) :=
  propLogic32 _ _ _ Shared03.fact127 Shared02.fact1347 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact420 : PrespectralSpace (sp5) :=
  propLogic32 _ _ _ Shared03.fact934 Shared02.fact1333 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact421 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic29 _ _ _ Shared02.fact1325 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact422 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic35 _ _ _ Shared03.fact174 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact423 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic35 _ _ _ Shared03.fact945 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact424 : ¬(Finite (sp5)) :=
  propLogic35 _ _ _ Shared03.fact938 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact425 : Countable (sp5) :=
  propLogic32 _ _ _ Shared03.fact144 fact397 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact426 : FirstCountableTopology (sp5) :=
  propLogic32 _ _ _ Shared03.fact940 Shared02.fact1345 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact427 : SecondCountableTopology (sp5) :=
  propLogic32 _ _ _ Shared03.fact949 Shared02.fact1354 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact428 : ¬(BaireSpace (sp5)) :=
  propLogic29 _ _ _ Shared02.fact1316 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact429 : T0Space (sp5) :=
  propLogic32 _ _ _ Shared03.fact198 Shared02.fact1359 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact430 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic35 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact431 : ¬(T1Space (sp4)) :=
  propLogic35 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact432 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic35 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact433 : ¬(T2Space (sp4)) :=
  propLogic35 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact434 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic29 _ _ _ Shared02.fact1340 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact435 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic29 _ _ _ Shared02.fact1360 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact436 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic29 _ _ _ Shared02.fact1355 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact437 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic35 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact438 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic29 _ _ _ Shared02.fact1350 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact439 : TopologyByExample.BSpace (sp4) :=
  propLogic32 _ _ _ Shared03.fact122 Shared02.fact1315 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact440 : TopologyByExample.CSpace (sp4) :=
  propLogic32 _ _ _ Shared03.fact123 Shared02.fact1320 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact441 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic32 _ _ _ Shared03.fact125 Shared02.fact1339 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact442 : CompactSpace (sp4) :=
  propLogic32 _ _ _ Shared03.fact621 Shared02.fact1329 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact443 : LocallyCompactSpace (sp4) :=
  propLogic32 _ _ _ Shared03.fact124 Shared02.fact1347 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact444 : PrespectralSpace (sp4) :=
  propLogic32 _ _ _ Shared03.fact623 Shared02.fact1333 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact445 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic29 _ _ _ Shared02.fact1325 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact446 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic43 _ _ _ fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact447 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic29 _ _ _ fact446 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact448 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic35 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact449 : ¬(Finite (sp4)) :=
  propLogic35 _ _ _ Shared03.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact450 : Countable (sp4) :=
  propLogic32 _ _ _ Shared03.fact143 fact397 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact451 : FirstCountableTopology (sp4) :=
  propLogic32 _ _ _ Shared03.fact1045 Shared02.fact1345 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact452 : SecondCountableTopology (sp4) :=
  propLogic32 _ _ _ Shared03.fact1044 Shared02.fact1354 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact453 : ¬(BaireSpace (sp4)) :=
  propLogic29 _ _ _ Shared02.fact1316 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact454 : T0Space (sp4) :=
  propLogic32 _ _ _ Shared03.fact90 Shared02.fact1359 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact455 : ¬(T1Space (sp20)) :=
  propLogic41 _ _ _ Shared03.fact646 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact456 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic41 _ _ _ Shared02.fact1035 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact457 : ¬(T2Space (sp20)) :=
  propLogic41 _ _ _ Shared02.fact1051 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact458 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic41 _ _ _ Shared02.fact1055 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact459 : ¬(Finite (sp20)) :=
  propLogic41 _ _ _ Shared02.fact1030 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact460 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic43 _ _ _ Shared02.fact700 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (sp60)))
private theorem fact461 : ¬(T1Space (sp31)) :=
  propLogic41 _ _ _ Shared03.fact242 («conditional_rule.sum-t1» (X := (sp68)) (Y := (sp60)))
private theorem fact462 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic41 _ _ _ Shared03.fact238 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (sp60)))
private theorem fact463 : ¬(T2Space (sp31)) :=
  propLogic41 _ _ _ Shared03.fact243 («conditional_rule.sum-t2» (X := (sp68)) (Y := (sp60)))
private theorem fact464 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic41 _ _ _ Shared03.fact233 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (sp60)))
private theorem fact465 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic41 _ _ _ Shared03.fact237 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (sp60)))
private theorem fact466 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic41 _ _ _ Shared03.fact240 («conditional_rule.sum-sober» (X := (sp68)) (Y := (sp60)))
private theorem fact467 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic43 _ _ _ Shared02.fact875 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (sp60)))
private theorem fact468 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic41 _ _ _ Shared03.fact239 («conditional_rule.sum-scott» (X := (sp68)) (Y := (sp60)))
private theorem fact469 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic43 _ _ _ Shared02.fact876 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (sp60)))
private theorem fact470 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic43 _ _ _ Shared02.fact878 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (sp60)))
private theorem fact471 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic45 _ _ _ Shared03.fact229 Shared02.fact881 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (sp60)))
private theorem fact472 : CompactSpace (sp31) :=
  propLogic45 _ _ _ Shared03.fact220 Shared02.fact879 («conditional_rule.sum-compact» (X := (sp68)) (Y := (sp60)))
private theorem fact473 : LocallyCompactSpace (sp31) :=
  propLogic45 _ _ _ Shared03.fact228 Shared02.fact885 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (sp60)))
private theorem fact474 : PrespectralSpace (sp31) :=
  propLogic45 _ _ _ Shared03.fact221 Shared02.fact880 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (sp60)))
private theorem fact475 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic45 _ _ _ Shared03.fact219 Shared02.fact670 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (sp60)))
private theorem fact476 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic41 _ _ _ Shared03.fact224 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (sp60)))
private theorem fact477 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic41 _ _ _ Shared03.fact244 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (sp60)))
private theorem fact478 : ¬(Finite (sp31)) :=
  propLogic41 _ _ _ Shared03.fact235 («conditional_rule.sum-finite» (X := (sp68)) (Y := (sp60)))
private theorem fact479 : Countable (sp31) :=
  propLogic45 _ _ _ Shared03.fact232 Shared02.fact882 («conditional_rule.sum-countable» (X := (sp68)) (Y := (sp60)))
private theorem fact480 : FirstCountableTopology (sp31) :=
  propLogic45 _ _ _ Shared03.fact236 Shared02.fact685 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (sp60)))
private theorem fact481 : SecondCountableTopology (sp31) :=
  propLogic45 _ _ _ Shared03.fact231 Shared02.fact694 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (sp60)))
private theorem fact482 : ¬(BaireSpace (sp31)) :=
  propLogic43 _ _ _ Shared02.fact877 («conditional_rule.sum-baire» (X := (sp68)) (Y := (sp60)))
private theorem fact483 : T0Space (sp31) :=
  propLogic45 _ _ _ Shared03.fact230 Shared02.fact703 («conditional_rule.sum-t0» (X := (sp68)) (Y := (sp60)))
private theorem fact484 : TopologyByExample.TDSpace (sp58) :=
  propLogic64 _ _ _ Shared03.fact833 Shared03.fact241 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact485 : ¬(T1Space (sp58)) :=
  propLogic38 _ _ _ Shared03.fact242 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact486 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact238 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact487 : ¬(T2Space (sp58)) :=
  propLogic38 _ _ _ Shared03.fact243 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact488 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact233 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact489 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact237 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact490 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact240 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact491 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic28 _ _ _ Shared03.fact801 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact492 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact239 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact493 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact809 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact494 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact808 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact495 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic64 _ _ _ Shared03.fact825 Shared03.fact229 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact496 : CompactSpace (sp58) :=
  propLogic64 _ _ _ Shared03.fact820 Shared03.fact220 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact497 : LocallyCompactSpace (sp58) :=
  propLogic64 _ _ _ Shared03.fact824 Shared03.fact228 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact498 : PrespectralSpace (sp58) :=
  propLogic64 _ _ _ Shared03.fact822 Shared03.fact221 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact499 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact327 Shared03.fact219 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact500 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact224 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact501 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact244 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact502 : ¬(Finite (sp58)) :=
  propLogic38 _ _ _ Shared03.fact235 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact503 : Countable (sp58) :=
  propLogic64 _ _ _ Shared03.fact811 Shared03.fact232 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact504 : FirstCountableTopology (sp58) :=
  propLogic64 _ _ _ Shared03.fact830 Shared03.fact236 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact505 : SecondCountableTopology (sp58) :=
  propLogic64 _ _ _ Shared03.fact829 Shared03.fact231 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact506 : ¬(BaireSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact814 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact507 : T0Space (sp58) :=
  propLogic64 _ _ _ Shared03.fact839 Shared03.fact230 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact508 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic35 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact509 : ¬(T1Space (sp26)) :=
  propLogic35 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact510 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic35 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact511 : ¬(T2Space (sp26)) :=
  propLogic35 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact512 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact233 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact513 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic29 _ _ _ fact512 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact514 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact237 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact515 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic29 _ _ _ fact514 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact516 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact240 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact517 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic29 _ _ _ fact516 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact518 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic35 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact519 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact239 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact520 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic29 _ _ _ fact519 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact521 : TopologyByExample.BSpace (sp51) :=
  propLogic32 _ _ _ Shared02.fact844 Shared03.fact216 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact522 : TopologyByExample.BSpace (sp26) :=
  propLogic32 _ _ _ Shared03.fact122 fact521 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact523 : TopologyByExample.CSpace (sp51) :=
  propLogic32 _ _ _ Shared02.fact849 Shared03.fact218 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact524 : TopologyByExample.CSpace (sp26) :=
  propLogic32 _ _ _ Shared03.fact123 fact523 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact525 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic32 _ _ _ Shared03.fact138 Shared03.fact229 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact526 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic32 _ _ _ Shared03.fact125 fact525 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact527 : CompactSpace (sp51) :=
  propLogic32 _ _ _ Shared03.fact637 Shared03.fact220 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact528 : CompactSpace (sp26) :=
  propLogic32 _ _ _ Shared03.fact621 fact527 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact529 : LocallyCompactSpace (sp51) :=
  propLogic32 _ _ _ Shared03.fact137 Shared03.fact228 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact530 : LocallyCompactSpace (sp26) :=
  propLogic32 _ _ _ Shared03.fact124 fact529 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact531 : PrespectralSpace (sp51) :=
  propLogic32 _ _ _ Shared03.fact671 Shared03.fact221 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact532 : PrespectralSpace (sp26) :=
  propLogic32 _ _ _ Shared03.fact623 fact531 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact533 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic32 _ _ _ Shared01.fact1240 Shared03.fact219 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact534 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic32 _ _ _ Shared03.fact1181 fact533 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact535 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact224 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact536 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic29 _ _ _ fact535 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact537 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic35 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact538 : ¬(Finite (sp26)) :=
  propLogic35 _ _ _ Shared03.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact539 : Countable (sp51) :=
  propLogic32 _ _ _ Shared03.fact148 Shared03.fact232 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact540 : Countable (sp26) :=
  propLogic32 _ _ _ Shared03.fact143 fact539 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact541 : FirstCountableTopology (sp51) :=
  propLogic32 _ _ _ Shared03.fact683 Shared03.fact236 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact542 : FirstCountableTopology (sp26) :=
  propLogic32 _ _ _ Shared03.fact1045 fact541 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact543 : SecondCountableTopology (sp51) :=
  propLogic32 _ _ _ Shared03.fact692 Shared03.fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact544 : SecondCountableTopology (sp26) :=
  propLogic32 _ _ _ Shared03.fact1044 fact543 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact545 : ¬(BaireSpace (sp51)) :=
  propLogic35 _ _ _ Shared03.fact663 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact546 : ¬(BaireSpace (sp26)) :=
  propLogic29 _ _ _ fact545 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact547 : T0Space (sp51) :=
  propLogic32 _ _ _ Shared03.fact203 Shared03.fact230 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact548 : T0Space (sp26) :=
  propLogic32 _ _ _ Shared03.fact90 fact547 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact549 : TopologyByExample.TDSpace (sp51) :=
  propLogic32 _ _ _ Shared03.fact644 Shared03.fact241 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact550 : ¬(T1Space (sp51)) :=
  propLogic29 _ _ _ Shared03.fact242 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact551 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact238 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact552 : ¬(T2Space (sp51)) :=
  propLogic29 _ _ _ Shared03.fact243 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact553 : AlexandrovDiscrete (sp51) :=
  propLogic32 _ _ _ Shared03.fact136 Shared03.fact215 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact554 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact244 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact555 : ¬(Finite (sp51)) :=
  propLogic29 _ _ _ Shared03.fact235 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition556 : Nonempty (CofiniteTopology ℕ) := by
  have h1130 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1130
  have h1129 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1130
    exact (inferInstance))
  exact h1129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition557 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1132 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1132
private theorem fact558 : ¬(T1Space (sp61)) :=
  have _h1131 : Nonempty (CofiniteTopology ℕ) := condition556
  have _h1133 : Nonempty TopologyByExample.NatUpperSpace := condition557
  propLogic38 _ _ _ Shared03.fact646 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact559 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1136 : Nonempty (CofiniteTopology ℕ) := condition556
  have _h1137 : Nonempty TopologyByExample.NatUpperSpace := condition557
  propLogic67 _ _ _ Shared03.fact870 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact560 : ¬(T2Space (sp61)) :=
  have _h1140 : Nonempty (CofiniteTopology ℕ) := condition556
  have _h1141 : Nonempty TopologyByExample.NatUpperSpace := condition557
  propLogic28 _ _ _ Shared03.fact882 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact561 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1144 : Nonempty (CofiniteTopology ℕ) := condition556
  have _h1145 : Nonempty TopologyByExample.NatUpperSpace := condition557
  propLogic28 _ _ _ Shared03.fact886 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact562 : ¬(Finite (sp61)) :=
  have _h1148 : Nonempty (CofiniteTopology ℕ) := condition556
  have _h1149 : Nonempty TopologyByExample.NatUpperSpace := condition557
  propLogic28 _ _ _ Shared03.fact866 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact563 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact564 : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic33 _ _ Shared03.fact817 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact565 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic29 _ _ _ Shared02.fact1069 («conditional_rule.sum-t-d» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact566 : ¬(T1Space (sp28)) :=
  propLogic29 _ _ _ Shared02.fact1071 («conditional_rule.sum-t1» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact567 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic29 _ _ _ Shared02.fact1066 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact568 : ¬(TopologyByExample.SoberSpace (sp69)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
private theorem fact569 : ¬(T2Space (sp69)) :=
  propLogic5 _ _ fact568 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp69)))
private theorem fact570 : ¬(T2Space (sp28)) :=
  propLogic35 _ _ _ fact569 («conditional_rule.sum-t2» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact571 : T1Space (sp69) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
private theorem fact572 : TopologyByExample.DSpace (sp69) :=
  propLogic0 _ _ fact571 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp69)))
private theorem fact573 : TopologyByExample.DSpace (sp28) :=
  propLogic32 _ _ _ fact572 Shared02.fact1063 («conditional_rule.sum-d-space» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact574 : TopologyByExample.AnticompactSpace (sp69) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact575 : TopologyByExample.KCSpace (sp69) :=
  propLogic12 _ _ _ fact574 fact571 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (sp69)))
private theorem fact576 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic6 _ _ fact575 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp69)))
private theorem fact577 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic32 _ _ _ fact576 Shared02.fact1075 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact578 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic35 _ _ _ fact568 («conditional_rule.sum-sober» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact579 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp69)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem fact580 : ¬(DiscreteTopology (sp69)) :=
  propLogic5 _ _ fact579 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (sp69)))
private theorem fact581 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic2 _ _ _ fact571 fact580 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp69)))
private theorem fact582 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic35 _ _ _ fact581 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact583 : TopologyByExample.TDSpace (sp69) :=
  propLogic0 _ _ fact571 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp69)))
private theorem fact584 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic14 _ _ _ fact583 fact581 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp69)))
private theorem fact585 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic35 _ _ _ fact584 («conditional_rule.sum-scott» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact586 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic48 _ _ _ fact572 fact568 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (sp69)))
private theorem fact587 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic1 _ _ fact586 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp69)))
private theorem fact588 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic35 _ _ _ fact587 («conditional_rule.sum-b-space» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact589 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic35 _ _ _ fact586 («conditional_rule.sum-c-space» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact590 : T0Space (sp69) :=
  propLogic0 _ _ fact571 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (sp69)))
private theorem fact591 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic112 _ _ _ _ fact590 fact576 fact568 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (sp69)))
private theorem fact592 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic35 _ _ _ fact591 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact593 : ¬(Finite (sp69)) :=
  propLogic5 _ _ fact579 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp69)))
private theorem fact594 : ¬(CompactSpace (sp69)) :=
  propLogic71 _ _ _ fact574 fact593 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (sp69)))
private theorem fact595 : ¬(CompactSpace (sp28)) :=
  propLogic35 _ _ _ fact594 («conditional_rule.sum-compact» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact596 : ¬(WeaklyLocallyCompactSpace (sp69)) :=
  propLogic3 _ _ _ _ fact574 fact571 fact580 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (sp69)))
private theorem fact597 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic1 _ _ fact596 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp69)))
private theorem fact598 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic35 _ _ _ fact597 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact599 : ¬(PrespectralSpace (sp69)) :=
  propLogic1 _ _ fact597 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp69)))
private theorem fact600 : ¬(PrespectralSpace (sp28)) :=
  propLogic35 _ _ _ fact599 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact601 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic29 _ _ _ Shared02.fact1059 («conditional_rule.sum-coherent» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact602 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic25 _ _ _ fact575 fact593 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (sp69)))
private theorem fact603 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic35 _ _ _ fact602 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact604 : ¬(TotallySeparatedSpace (sp69)) :=
  propLogic5 _ _ fact569 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp69)))
private theorem fact605 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic9 _ _ _ fact590 fact604 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (sp69)))
private theorem fact606 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic35 _ _ _ fact605 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact607 : ¬(Finite (sp28)) :=
  propLogic35 _ _ _ fact593 («conditional_rule.sum-finite» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact608 : ¬(TopologicalSpace.SeparableSpace (sp69)) :=
  have h1238 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1238
  (by
    let X := ℝ
    let h_uncountable := h1238
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
private theorem fact609 : ¬(Countable (sp69)) :=
  propLogic1 _ _ fact608 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp69)))
private theorem fact610 : ¬(Countable (sp28)) :=
  propLogic35 _ _ _ fact609 («conditional_rule.sum-countable» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact611 : TopologyByExample.SequentiallyDiscreteSpace (sp69) :=
  propLogic12 _ _ _ fact574 fact571 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (sp69)))
private theorem fact612 : ¬(FrechetUrysohnSpace (sp69)) :=
  propLogic14 _ _ _ fact611 fact580 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (sp69)))
private theorem fact613 : ¬(FirstCountableTopology (sp69)) :=
  propLogic1 _ _ fact612 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp69)))
private theorem fact614 : ¬(FirstCountableTopology (sp28)) :=
  propLogic35 _ _ _ fact613 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact615 : ¬(SecondCountableTopology (sp69)) :=
  propLogic1 _ _ fact608 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (sp69)))
private theorem fact616 : ¬(SecondCountableTopology (sp28)) :=
  propLogic35 _ _ _ fact615 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact617 : BaireSpace (sp69) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
private theorem fact618 : BaireSpace (sp28) :=
  propLogic32 _ _ _ fact617 Shared02.fact1058 («conditional_rule.sum-baire» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact619 : T0Space (sp28) :=
  propLogic32 _ _ _ fact590 Shared02.fact1070 («conditional_rule.sum-t0» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact620 : TopologyByExample.TDSpace (sp55) :=
  propLogic32 _ _ _ Shared03.fact1028 fact583 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact621 : TopologyByExample.TDSpace (sp30) :=
  propLogic33 _ _ fact620 («conditional_rule.closed-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition622 : Nonempty TopologyByExample.Telophase := by
  have h1263 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h1263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition623 : Nonempty (sp55) := by
  have h1264 : Nonempty TopologyByExample.Telophase := condition622
  let : Nonempty TopologyByExample.Telophase := h1264
  have h1262 : Nonempty (sp55) := inferInstance
  exact h1262
private theorem fact624 : ¬(T1Space (sp30)) :=
  have _h1265 : Nonempty (sp55) := condition623
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact625 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h1268 : Nonempty (sp55) := condition623
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact626 : ¬(T2Space (sp30)) :=
  have _h1271 : Nonempty (sp55) := condition623
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact627 : TopologyByExample.DSpace (sp55) :=
  propLogic32 _ _ _ Shared03.fact1040 fact572 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact628 : TopologyByExample.DSpace (sp30) :=
  propLogic33 _ _ fact627 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact629 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic32 _ _ _ Shared03.fact1062 fact576 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact630 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic33 _ _ fact629 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact631 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic29 _ _ _ fact568 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact632 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic31 _ _ fact631 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact633 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic29 _ _ _ fact581 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact634 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic30 _ _ fact633 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact635 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic29 _ _ _ fact584 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact636 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic36 _ _ _ fact635 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact637 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic29 _ _ _ fact587 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact638 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic31 _ _ fact637 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact639 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic29 _ _ _ fact586 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact640 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic31 _ _ fact639 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact641 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic29 _ _ _ fact591 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact642 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic31 _ _ fact641 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact643 : ¬(CompactSpace (sp55)) :=
  propLogic29 _ _ _ fact594 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact644 : ¬(CompactSpace (sp30)) :=
  propLogic31 _ _ fact643 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact645 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic29 _ _ _ fact597 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact646 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic31 _ _ fact645 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact647 : ¬(PrespectralSpace (sp55)) :=
  propLogic29 _ _ _ fact599 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact648 : ¬(PrespectralSpace (sp30)) :=
  propLogic31 _ _ fact647 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact649 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic35 _ _ _ Shared03.fact1032 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact650 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic31 _ _ fact649 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact651 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic29 _ _ _ fact602 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact652 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic31 _ _ fact651 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact653 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h1326 : Nonempty (sp55) := condition623
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact654 : ¬(Finite (sp55)) :=
  propLogic29 _ _ _ fact593 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact655 : ¬(Finite (sp30)) :=
  propLogic31 _ _ fact654 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact656 : ¬(Countable (sp55)) :=
  propLogic29 _ _ _ fact609 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact657 : ¬(Countable (sp30)) :=
  propLogic31 _ _ fact656 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact658 : ¬(FirstCountableTopology (sp55)) :=
  propLogic29 _ _ _ fact613 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact659 : ¬(FirstCountableTopology (sp30)) :=
  propLogic31 _ _ fact658 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact660 : ¬(SecondCountableTopology (sp55)) :=
  propLogic29 _ _ _ fact615 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact661 : ¬(SecondCountableTopology (sp30)) :=
  propLogic31 _ _ fact660 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact662 : BaireSpace (sp30) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact663 : T0Space (sp55) :=
  propLogic32 _ _ _ Shared03.fact1056 fact590 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact664 : T0Space (sp30) :=
  propLogic33 _ _ fact663 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact665 : T1Space (sp55) :=
  propLogic32 _ _ _ Shared03.fact1027 fact571 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact666 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic35 _ _ _ Shared01.fact1545 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact667 : ¬(T2Space (sp55)) :=
  propLogic29 _ _ _ fact569 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact668 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic29 _ _ _ fact605 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact669 : BaireSpace (sp55) :=
  propLogic32 _ _ _ Shared03.fact1022 fact617 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact670 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic31 _ _ fact565 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition671 : Nonempty (sp69) := by
  have h1365 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1365
  have h1364 : Nonempty (sp69) := (by
    let X := ℝ
    let h_uncountable := h1365
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h1364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition672 : Nonempty (sp28) := by
  have h1366 : Nonempty (sp69) := condition671
  let : Nonempty (sp69) := h1366
  have h1363 : Nonempty (sp28) := inferInstance
  exact h1363
private theorem fact673 : ¬(T1Space (sp9)) :=
  have _h1367 : Nonempty (sp28) := condition672
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact674 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h1370 : Nonempty (sp28) := condition672
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact675 : ¬(T2Space (sp9)) :=
  have _h1373 : Nonempty (sp28) := condition672
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact676 : TopologyByExample.DSpace (sp9) :=
  propLogic33 _ _ fact573 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact677 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic33 _ _ fact577 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact678 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic31 _ _ fact578 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact679 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic31 _ _ fact582 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact680 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic31 _ _ fact585 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact681 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic31 _ _ fact588 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact682 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic31 _ _ fact589 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact683 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic31 _ _ fact592 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact684 : CompactSpace (sp9) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact685 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic31 _ _ fact598 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact686 : ¬(PrespectralSpace (sp9)) :=
  propLogic31 _ _ fact600 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact687 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic31 _ _ fact601 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact688 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic31 _ _ fact603 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact689 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1402 : Nonempty (sp28) := condition672
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact690 : ¬(Finite (sp9)) :=
  propLogic31 _ _ fact607 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact691 : ¬(Countable (sp9)) :=
  propLogic31 _ _ fact610 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact692 : ¬(FirstCountableTopology (sp9)) :=
  propLogic31 _ _ fact614 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact693 : ¬(SecondCountableTopology (sp9)) :=
  propLogic31 _ _ fact616 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact694 : BaireSpace (sp9) :=
  propLogic33 _ _ fact618 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact695 : T0Space (sp9) :=
  propLogic33 _ _ fact619 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact696 : TopologyByExample.TDSpace (sp32) :=
  propLogic33 _ _ fact620 («conditional_rule.open-extension-t-d» (X := (sp55)))
private theorem fact697 : ¬(T1Space (sp32)) :=
  have _h1419 : Nonempty (sp55) := condition623
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact698 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h1422 : Nonempty (sp55) := condition623
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact699 : ¬(T2Space (sp32)) :=
  have _h1425 : Nonempty (sp55) := condition623
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact700 : TopologyByExample.DSpace (sp32) :=
  propLogic33 _ _ fact627 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact701 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic33 _ _ fact629 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact702 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic31 _ _ fact631 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact703 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic31 _ _ fact633 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact704 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic31 _ _ fact635 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact705 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic31 _ _ fact637 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact706 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic31 _ _ fact639 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact707 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic31 _ _ fact641 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact708 : CompactSpace (sp32) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact709 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic31 _ _ fact645 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact710 : ¬(PrespectralSpace (sp32)) :=
  propLogic31 _ _ fact647 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact711 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic31 _ _ fact649 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact712 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic31 _ _ fact651 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact713 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h1454 : Nonempty (sp55) := condition623
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact714 : ¬(Finite (sp32)) :=
  propLogic31 _ _ fact654 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact715 : ¬(Countable (sp32)) :=
  propLogic31 _ _ fact656 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact716 : ¬(FirstCountableTopology (sp32)) :=
  propLogic31 _ _ fact658 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact717 : ¬(SecondCountableTopology (sp32)) :=
  propLogic31 _ _ fact660 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact718 : BaireSpace (sp32) :=
  propLogic33 _ _ fact669 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact719 : T0Space (sp32) :=
  propLogic33 _ _ fact663 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact720 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic35 _ _ _ Shared03.fact877 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact721 : ¬(T1Space (sp53)) :=
  propLogic35 _ _ _ Shared03.fact880 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact722 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic35 _ _ _ Shared02.fact1065 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact723 : ¬(T2Space (sp53)) :=
  propLogic29 _ _ _ fact569 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact724 : TopologyByExample.DSpace (sp53) :=
  propLogic32 _ _ _ Shared03.fact862 fact572 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact725 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic32 _ _ _ Shared03.fact861 fact576 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact726 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic29 _ _ _ fact568 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact727 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic29 _ _ _ fact581 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact728 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic29 _ _ _ fact584 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact729 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic29 _ _ _ fact587 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact730 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic29 _ _ _ fact586 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact731 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic29 _ _ _ fact591 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact732 : ¬(CompactSpace (sp53)) :=
  propLogic29 _ _ _ fact594 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact733 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic29 _ _ _ fact597 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact734 : ¬(PrespectralSpace (sp53)) :=
  propLogic29 _ _ _ fact599 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact735 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic0 _ _ fact575 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp69)))
private theorem fact736 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic32 _ _ _ Shared00.fact975 fact735 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact737 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic29 _ _ _ fact602 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact738 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic29 _ _ _ fact605 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact739 : ¬(Finite (sp53)) :=
  propLogic29 _ _ _ fact593 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact740 : ¬(Countable (sp53)) :=
  propLogic29 _ _ _ fact609 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact741 : ¬(FirstCountableTopology (sp53)) :=
  propLogic29 _ _ _ fact613 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact742 : ¬(SecondCountableTopology (sp53)) :=
  propLogic29 _ _ _ fact615 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact743 : BaireSpace (sp53) :=
  propLogic32 _ _ _ Shared00.fact974 fact617 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact744 : T0Space (sp53) :=
  propLogic32 _ _ _ Shared03.fact859 fact590 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact745 : TopologyByExample.TDSpace (sp54) :=
  propLogic22 _ _ fact583 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact746 : ¬(T1Space (sp54)) :=
  have _h1521 : Nonempty (sp69) := condition671
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact747 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1524 : Nonempty (sp69) := condition671
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact748 : ¬(T2Space (sp54)) :=
  have _h1527 : Nonempty (sp69) := condition671
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact749 : TopologyByExample.DSpace (sp54) :=
  propLogic22 _ _ fact572 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact750 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic22 _ _ fact576 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact751 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic18 _ _ fact568 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact752 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic19 _ _ fact581 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact753 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic109 _ _ _ fact584 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact754 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic18 _ _ fact587 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact755 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic18 _ _ fact586 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact756 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic18 _ _ fact591 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact757 : ¬(CompactSpace (sp54)) :=
  propLogic18 _ _ fact594 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact758 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic18 _ _ fact597 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact759 : ¬(PrespectralSpace (sp54)) :=
  propLogic18 _ _ fact599 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact760 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic22 _ _ fact735 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact761 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic18 _ _ fact602 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact762 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1556 : Nonempty (sp69) := condition671
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact763 : ¬(Finite (sp54)) :=
  propLogic18 _ _ fact593 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact764 : ¬(Countable (sp54)) :=
  propLogic18 _ _ fact609 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact765 : ¬(FirstCountableTopology (sp54)) :=
  propLogic18 _ _ fact613 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact766 : ¬(SecondCountableTopology (sp54)) :=
  propLogic18 _ _ fact615 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact767 : BaireSpace (sp54) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact768 : T0Space (sp54) :=
  propLogic22 _ _ fact590 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact769 : TopologyByExample.TDSpace (sp48) :=
  propLogic64 _ _ _ Shared03.fact1384 fact583 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact770 : T1Space (sp48) :=
  propLogic64 _ _ _ Shared03.fact1362 fact571 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact771 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1374 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact772 : ¬(T2Space (sp48)) :=
  propLogic38 _ _ _ fact569 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact773 : TopologyByExample.DSpace (sp48) :=
  propLogic64 _ _ _ Shared03.fact1363 fact572 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact774 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic64 _ _ _ Shared03.fact1393 fact576 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact775 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic38 _ _ _ fact568 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact776 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic38 _ _ _ fact581 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact777 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic38 _ _ _ fact584 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact778 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic38 _ _ _ fact587 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact779 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic38 _ _ _ fact586 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact780 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic38 _ _ _ fact591 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact781 : ¬(CompactSpace (sp48)) :=
  propLogic38 _ _ _ fact594 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact782 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic38 _ _ _ fact597 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact783 : ¬(PrespectralSpace (sp48)) :=
  propLogic38 _ _ _ fact599 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact784 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic64 _ _ _ Shared03.fact1349 fact735 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact785 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic38 _ _ _ fact602 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact786 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic38 _ _ _ fact605 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact787 : ¬(Finite (sp48)) :=
  propLogic38 _ _ _ fact593 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact788 : ¬(Countable (sp48)) :=
  propLogic38 _ _ _ fact609 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact789 : ¬(FirstCountableTopology (sp48)) :=
  propLogic38 _ _ _ fact613 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact790 : ¬(SecondCountableTopology (sp48)) :=
  propLogic38 _ _ _ fact615 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact791 : BaireSpace (sp48) :=
  propLogic64 _ _ _ Shared02.fact497 fact617 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact792 : T0Space (sp48) :=
  propLogic64 _ _ _ Shared03.fact1388 fact590 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact793 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic31 _ _ fact720 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition794 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1622 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition795 : Nonempty (sp53) := by
  have h1623 : Nonempty TopologyByExample.SpecRealSpace := condition794
  let : Nonempty TopologyByExample.SpecRealSpace := h1623
  have h1621 : Nonempty (sp53) := inferInstance
  exact h1621
private theorem fact796 : ¬(T1Space (sp29)) :=
  have _h1624 : Nonempty (sp53) := condition795
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact797 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1627 : Nonempty (sp53) := condition795
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact798 : ¬(T2Space (sp29)) :=
  have _h1630 : Nonempty (sp53) := condition795
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact799 : TopologyByExample.DSpace (sp29) :=
  propLogic33 _ _ fact724 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact800 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic33 _ _ fact725 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact801 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic31 _ _ fact726 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact802 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic31 _ _ fact727 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact803 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic31 _ _ fact728 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact804 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic31 _ _ fact729 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact805 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic31 _ _ fact730 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact806 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic31 _ _ fact731 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact807 : CompactSpace (sp29) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact808 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic31 _ _ fact733 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact809 : ¬(PrespectralSpace (sp29)) :=
  propLogic31 _ _ fact734 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact810 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic33 _ _ fact736 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact811 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic31 _ _ fact737 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact812 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1659 : Nonempty (sp53) := condition795
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact813 : ¬(Finite (sp29)) :=
  propLogic31 _ _ fact739 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact814 : ¬(Countable (sp29)) :=
  propLogic31 _ _ fact740 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact815 : ¬(FirstCountableTopology (sp29)) :=
  propLogic31 _ _ fact741 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact816 : ¬(SecondCountableTopology (sp29)) :=
  propLogic31 _ _ fact742 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact817 : BaireSpace (sp29) :=
  propLogic33 _ _ fact743 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact818 : T0Space (sp29) :=
  propLogic33 _ _ fact744 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact819 : TopologyByExample.TDSpace (sp57) :=
  propLogic33 _ _ fact583 («conditional_rule.open-extension-t-d» (X := (sp69)))
private theorem fact820 : ¬(T1Space (sp57)) :=
  have _h1676 : Nonempty (sp69) := condition671
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact821 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h1679 : Nonempty (sp69) := condition671
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact822 : ¬(T2Space (sp57)) :=
  have _h1682 : Nonempty (sp69) := condition671
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact823 : TopologyByExample.DSpace (sp57) :=
  propLogic33 _ _ fact572 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact824 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic33 _ _ fact576 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact825 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic31 _ _ fact568 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact826 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic31 _ _ fact581 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact827 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic31 _ _ fact584 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact828 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic31 _ _ fact587 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact829 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic31 _ _ fact586 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact830 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic31 _ _ fact591 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact831 : CompactSpace (sp57) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact832 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic31 _ _ fact597 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact833 : ¬(PrespectralSpace (sp57)) :=
  propLogic31 _ _ fact599 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact834 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic33 _ _ fact735 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact835 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic31 _ _ fact602 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact836 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h1711 : Nonempty (sp69) := condition671
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact837 : ¬(Finite (sp57)) :=
  propLogic31 _ _ fact593 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact838 : ¬(Countable (sp57)) :=
  propLogic31 _ _ fact609 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact839 : ¬(FirstCountableTopology (sp57)) :=
  propLogic31 _ _ fact613 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact840 : ¬(SecondCountableTopology (sp57)) :=
  propLogic31 _ _ fact615 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact841 : BaireSpace (sp57) :=
  propLogic33 _ _ fact617 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact842 : T0Space (sp57) :=
  propLogic33 _ _ fact590 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact843 : PrespectralSpace (TopologyByExample.ClosedExtension (sp15)) :=
  propLogic33 _ _ fact3 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact844 : TopologyByExample.TDSpace (sp21) :=
  propLogic33 _ _ fact6 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition845 : Nonempty (sp42) := by
  have h1731 : Nonempty (sp68) := condition217
  let : Nonempty (sp68) := h1731
  have h1730 : Nonempty (sp42) := inferInstance
  exact h1730
private theorem fact846 : ¬(T1Space (sp21)) :=
  have _h1732 : Nonempty (sp42) := condition845
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact847 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1735 : Nonempty (sp42) := condition845
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact848 : ¬(T2Space (sp21)) :=
  have _h1738 : Nonempty (sp42) := condition845
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact849 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic31 _ _ fact10 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact850 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic31 _ _ fact11 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact851 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic31 _ _ fact12 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact852 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic30 _ _ fact13 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact853 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic36 _ _ _ fact14 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact854 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic31 _ _ fact15 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact855 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic31 _ _ fact16 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact856 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic33 _ _ fact17 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact857 : CompactSpace (sp21) :=
  propLogic33 _ _ fact18 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact858 : LocallyCompactSpace (sp21) :=
  propLogic33 _ _ fact19 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact859 : PrespectralSpace (sp21) :=
  propLogic33 _ _ fact20 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact860 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic33 _ _ fact21 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact861 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic31 _ _ fact22 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact862 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1767 : Nonempty (sp42) := condition845
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact863 : ¬(Finite (sp21)) :=
  propLogic31 _ _ fact24 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact864 : Countable (sp21) :=
  propLogic33 _ _ fact25 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact865 : ¬(FirstCountableTopology (sp21)) :=
  propLogic31 _ _ fact26 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact866 : ¬(SecondCountableTopology (sp21)) :=
  propLogic31 _ _ fact27 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact867 : BaireSpace (sp21) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact868 : T0Space (sp21) :=
  propLogic33 _ _ fact29 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact869 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic31 _ _ fact30 («conditional_rule.closed-extension-t-d» (X := (sp13)))
private theorem fact870 : ¬(T1Space (sp1)) :=
  have _h1784 : Nonempty (sp13) := condition56
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp13)))
private theorem fact871 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h1787 : Nonempty (sp13) := condition56
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp13)))
private theorem fact872 : ¬(T2Space (sp1)) :=
  have _h1790 : Nonempty (sp13) := condition56
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp13)))
private theorem fact873 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic31 _ _ fact34 («conditional_rule.closed-extension-d-space» (X := (sp13)))
private theorem fact874 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic31 _ _ fact35 («conditional_rule.closed-extension-well-filtered» (X := (sp13)))
private theorem fact875 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic31 _ _ fact36 («conditional_rule.closed-extension-sober» (X := (sp13)))
private theorem fact876 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic30 _ _ fact37 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp13)))
private theorem fact877 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic36 _ _ _ fact38 («conditional_rule.closed-extension-scott» (X := (sp13)))
private theorem fact878 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic31 _ _ fact39 («conditional_rule.closed-extension-b-space» (X := (sp13)))
private theorem fact879 : TopologyByExample.CSpace (sp1) :=
  propLogic33 _ _ fact40 («conditional_rule.closed-extension-c-space» (X := (sp13)))
private theorem fact880 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic33 _ _ fact41 («conditional_rule.closed-extension-core-compact» (X := (sp13)))
private theorem fact881 : ¬(CompactSpace (sp1)) :=
  propLogic31 _ _ fact42 («conditional_rule.closed-extension-compact» (X := (sp13)))
private theorem fact882 : LocallyCompactSpace (sp1) :=
  propLogic33 _ _ fact43 («conditional_rule.closed-extension-locally-compact» (X := (sp13)))
private theorem fact883 : ¬(PrespectralSpace (sp1)) :=
  propLogic31 _ _ fact44 («conditional_rule.closed-extension-compact-open-basis» (X := (sp13)))
private theorem fact884 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic31 _ _ fact45 («conditional_rule.closed-extension-coherent» (X := (sp13)))
private theorem fact885 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic31 _ _ fact46 («conditional_rule.closed-extension-noetherian» (X := (sp13)))
private theorem fact886 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h1819 : Nonempty (sp13) := condition56
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp13)))
private theorem fact887 : ¬(Finite (sp1)) :=
  propLogic31 _ _ fact48 («conditional_rule.closed-extension-finite» (X := (sp13)))
private theorem fact888 : ¬(Countable (sp1)) :=
  propLogic31 _ _ fact49 («conditional_rule.closed-extension-countable» (X := (sp13)))
private theorem fact889 : FirstCountableTopology (sp1) :=
  propLogic33 _ _ fact50 («conditional_rule.closed-extension-first-countable» (X := (sp13)))
private theorem fact890 : ¬(SecondCountableTopology (sp1)) :=
  propLogic31 _ _ fact51 («conditional_rule.closed-extension-second-countable» (X := (sp13)))
private theorem fact891 : BaireSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp13)))
private theorem fact892 : T0Space (sp1) :=
  propLogic33 _ _ fact53 («conditional_rule.closed-extension-t0» (X := (sp13)))
private theorem fact893 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic41 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact894 : ¬(T1Space (sp14)) :=
  propLogic41 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact895 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic41 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact896 : ¬(T2Space (sp14)) :=
  propLogic41 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact897 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic43 _ _ _ Shared01.fact665 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact898 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic43 _ _ _ Shared01.fact691 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact899 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic43 _ _ _ Shared01.fact682 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact900 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic41 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact901 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic43 _ _ _ Shared01.fact675 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact902 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic43 _ _ _ Shared01.fact648 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact903 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic43 _ _ _ Shared01.fact651 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact904 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic45 _ _ _ Shared03.fact125 Shared01.fact661 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact905 : CompactSpace (sp14) :=
  propLogic45 _ _ _ Shared03.fact621 Shared01.fact654 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact906 : LocallyCompactSpace (sp14) :=
  propLogic45 _ _ _ Shared03.fact124 Shared01.fact672 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact907 : PrespectralSpace (sp14) :=
  propLogic45 _ _ _ Shared03.fact623 Shared01.fact657 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact908 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic43 _ _ _ Shared01.fact652 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact909 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic43 _ _ _ Shared01.fact674 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact910 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic41 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact911 : ¬(Finite (sp14)) :=
  propLogic41 _ _ _ Shared03.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact912 : ¬(Countable (sp14)) :=
  propLogic43 _ _ _ Shared01.fact663 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact913 : FirstCountableTopology (sp14) :=
  propLogic45 _ _ _ Shared03.fact1045 Shared01.fact669 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact914 : ¬(SecondCountableTopology (sp14)) :=
  propLogic43 _ _ _ Shared01.fact678 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact915 : BaireSpace (sp14) :=
  propLogic45 _ _ _ Shared02.fact450 Shared01.fact650 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact916 : T0Space (sp14) :=
  propLogic45 _ _ _ Shared03.fact90 Shared01.fact686 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact917 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic41 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact918 : ¬(T1Space (sp11)) :=
  propLogic41 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact919 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic41 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact920 : ¬(T2Space (sp11)) :=
  propLogic41 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact921 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact735 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact922 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact762 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact923 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact753 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact924 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic41 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact925 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact749 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact926 : TopologyByExample.BSpace (sp11) :=
  propLogic45 _ _ _ Shared03.fact122 Shared03.fact710 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact927 : TopologyByExample.CSpace (sp11) :=
  propLogic45 _ _ _ Shared03.fact123 Shared03.fact719 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact928 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic45 _ _ _ Shared03.fact125 Shared03.fact730 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact929 : CompactSpace (sp11) :=
  propLogic45 _ _ _ Shared03.fact621 Shared03.fact723 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact930 : LocallyCompactSpace (sp11) :=
  propLogic45 _ _ _ Shared03.fact124 Shared03.fact746 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact931 : PrespectralSpace (sp11) :=
  propLogic45 _ _ _ Shared03.fact623 Shared03.fact727 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact932 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact720 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact933 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic43 _ _ _ Shared03.fact748 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact934 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic41 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact935 : ¬(Finite (sp11)) :=
  propLogic41 _ _ _ Shared03.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact936 : ¬(Countable (sp11)) :=
  propLogic43 _ _ _ Shared03.fact733 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact937 : FirstCountableTopology (sp11) :=
  propLogic45 _ _ _ Shared03.fact1045 Shared03.fact741 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact938 : ¬(SecondCountableTopology (sp11)) :=
  propLogic43 _ _ _ Shared03.fact751 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact939 : BaireSpace (sp11) :=
  propLogic45 _ _ _ Shared02.fact450 Shared03.fact717 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact940 : T0Space (sp11) :=
  propLogic45 _ _ _ Shared03.fact90 Shared03.fact757 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact941 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic31 _ _ fact128 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact942 : ¬(T1Space (sp24)) :=
  have _h1932 : Nonempty (sp46) := condition153
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact943 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h1935 : Nonempty (sp46) := condition153
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact944 : ¬(T2Space (sp24)) :=
  have _h1938 : Nonempty (sp46) := condition153
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact945 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic31 _ _ fact132 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact946 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic31 _ _ fact133 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact947 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic31 _ _ fact134 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact948 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic30 _ _ fact135 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact949 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic36 _ _ _ fact136 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact950 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic31 _ _ fact137 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact951 : TopologyByExample.CSpace (sp24) :=
  propLogic33 _ _ fact138 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact952 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic33 _ _ fact139 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact953 : ¬(CompactSpace (sp24)) :=
  propLogic31 _ _ fact140 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact954 : LocallyCompactSpace (sp24) :=
  propLogic33 _ _ fact141 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact955 : ¬(PrespectralSpace (sp24)) :=
  propLogic31 _ _ fact142 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact956 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic33 _ _ fact143 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact957 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic31 _ _ fact144 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact958 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h1967 : Nonempty (sp46) := condition153
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact959 : ¬(Finite (sp24)) :=
  propLogic31 _ _ fact146 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact960 : ¬(Countable (sp24)) :=
  propLogic31 _ _ fact147 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact961 : FirstCountableTopology (sp24) :=
  propLogic33 _ _ fact148 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact962 : ¬(SecondCountableTopology (sp24)) :=
  propLogic31 _ _ fact149 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact963 : BaireSpace (sp24) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact964 : T0Space (sp24) :=
  propLogic33 _ _ fact151 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact965 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic31 _ _ fact201 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact966 : ¬(T1Space (sp6)) :=
  have _h1984 : Nonempty (sp18) := condition230
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact967 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h1987 : Nonempty (sp18) := condition230
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact968 : ¬(T2Space (sp6)) :=
  have _h1990 : Nonempty (sp18) := condition230
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact969 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic31 _ _ fact205 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact970 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic31 _ _ fact206 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact971 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic31 _ _ fact207 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact972 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic30 _ _ fact208 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact973 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic36 _ _ _ fact209 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact974 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic31 _ _ fact210 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact975 : TopologyByExample.CSpace (sp6) :=
  propLogic33 _ _ fact211 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact976 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic33 _ _ fact212 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact977 : ¬(CompactSpace (sp6)) :=
  propLogic31 _ _ fact213 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact978 : LocallyCompactSpace (sp6) :=
  propLogic33 _ _ fact214 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact979 : ¬(PrespectralSpace (sp6)) :=
  propLogic31 _ _ fact215 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact980 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic31 _ _ fact216 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact981 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic31 _ _ fact220 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact982 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2019 : Nonempty (sp18) := condition230
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact983 : ¬(Finite (sp6)) :=
  propLogic31 _ _ fact223 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact984 : ¬(Countable (sp6)) :=
  propLogic31 _ _ fact224 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact985 : FirstCountableTopology (sp6) :=
  propLogic33 _ _ fact225 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact986 : SecondCountableTopology (sp6) :=
  propLogic33 _ _ fact226 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact987 : BaireSpace (sp6) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact988 : T0Space (sp6) :=
  propLogic33 _ _ fact228 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact989 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic41 _ _ _ Shared02.fact1002 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact990 : ¬(T1Space (sp12)) :=
  propLogic43 _ _ _ Shared01.fact634 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact991 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic43 _ _ _ Shared01.fact620 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact992 : ¬(T2Space (sp12)) :=
  propLogic43 _ _ _ Shared01.fact636 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact993 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic43 _ _ _ Shared01.fact614 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact994 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic43 _ _ _ Shared01.fact637 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact995 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic43 _ _ _ Shared01.fact627 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact996 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic41 _ _ _ Shared02.fact976 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact997 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic43 _ _ _ Shared02.fact1349 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact998 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic41 _ _ _ Shared02.fact980 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact999 : TopologyByExample.CSpace (sp12) :=
  propLogic45 _ _ _ Shared03.fact1307 Shared02.fact1319 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact1000 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic45 _ _ _ Shared02.fact993 Shared02.fact1338 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact1001 : CompactSpace (sp12) :=
  propLogic45 _ _ _ Shared03.fact1318 Shared02.fact1328 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact1002 : LocallyCompactSpace (sp12) :=
  propLogic45 _ _ _ Shared03.fact1308 Shared02.fact1346 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact1003 : ¬(PrespectralSpace (sp12)) :=
  propLogic41 _ _ _ Shared02.fact979 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact1004 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic43 _ _ _ Shared02.fact1324 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact1005 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic43 _ _ _ fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact1006 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic43 _ _ _ Shared01.fact645 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact1007 : ¬(Finite (sp12)) :=
  propLogic43 _ _ _ fact222 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact1008 : ¬(Countable (sp12)) :=
  propLogic41 _ _ _ Shared02.fact975 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact1009 : FirstCountableTopology (sp12) :=
  propLogic45 _ _ _ Shared03.fact1323 Shared02.fact1344 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact1010 : SecondCountableTopology (sp12) :=
  propLogic45 _ _ _ Shared03.fact1322 Shared02.fact1353 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact1011 : BaireSpace (sp12) :=
  propLogic45 _ _ _ Shared03.fact1404 Shared01.fact593 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact1012 : T0Space (sp12) :=
  propLogic45 _ _ _ Shared03.fact1334 Shared02.fact1358 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp43)))
private theorem fact1013 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic31 _ _ fact278 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1014 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2085 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2085
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1015 : Nonempty (sp33) := by
  have h2086 : Nonempty TopologyByExample.NatTopScottSpace := condition1014
  let : Nonempty TopologyByExample.NatTopScottSpace := h2086
  have h2084 : Nonempty (sp33) := inferInstance
  exact h2084
private theorem fact1016 : ¬(T1Space (sp10)) :=
  have _h2087 : Nonempty (sp33) := condition1015
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1017 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2090 : Nonempty (sp33) := condition1015
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1018 : ¬(T2Space (sp10)) :=
  have _h2093 : Nonempty (sp33) := condition1015
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1019 : TopologyByExample.DSpace (sp10) :=
  propLogic33 _ _ fact282 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1020 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic31 _ _ fact283 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1021 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic31 _ _ fact284 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1022 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic30 _ _ fact285 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1023 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic36 _ _ _ fact286 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1024 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic31 _ _ fact287 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1025 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic31 _ _ fact288 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1026 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic33 _ _ fact289 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1027 : CompactSpace (sp10) :=
  propLogic33 _ _ fact290 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1028 : LocallyCompactSpace (sp10) :=
  propLogic33 _ _ fact291 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1029 : PrespectralSpace (sp10) :=
  propLogic33 _ _ fact292 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1030 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic31 _ _ fact293 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1031 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic31 _ _ fact294 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1032 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2122 : Nonempty (sp33) := condition1015
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1033 : ¬(Finite (sp10)) :=
  propLogic31 _ _ fact296 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1034 : ¬(Countable (sp10)) :=
  propLogic31 _ _ fact297 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1035 : FirstCountableTopology (sp10) :=
  propLogic33 _ _ fact298 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1036 : SecondCountableTopology (sp10) :=
  propLogic33 _ _ fact299 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1037 : BaireSpace (sp10) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1038 : T0Space (sp10) :=
  propLogic33 _ _ fact301 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1039 : TopologyByExample.TDSpace (sp36) :=
  propLogic33 _ _ Shared02.fact654 («conditional_rule.closed-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1040 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h2141 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h2141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1041 : Nonempty (sp59) := by
  have h2140 : Nonempty (CofiniteTopology ℕ) := condition556
  let : Nonempty (CofiniteTopology ℕ) := h2140
  have h2142 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1040
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2142
  have h2139 : Nonempty (sp59) := inferInstance
  exact h2139
private theorem fact1042 : ¬(T1Space (sp36)) :=
  have _h2143 : Nonempty (sp59) := condition1041
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact1043 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h2146 : Nonempty (sp59) := condition1041
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact1044 : ¬(T2Space (sp36)) :=
  have _h2149 : Nonempty (sp59) := condition1041
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact1045 : TopologyByExample.DSpace (sp36) :=
  propLogic33 _ _ Shared02.fact638 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact1046 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic31 _ _ Shared02.fact660 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact1047 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic31 _ _ Shared02.fact652 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact1048 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic30 _ _ Shared02.fact626 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact1049 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic36 _ _ _ Shared02.fact648 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact1050 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic31 _ _ Shared02.fact628 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact1051 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic31 _ _ Shared02.fact632 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact1052 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic33 _ _ Shared00.fact708 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact1053 : CompactSpace (sp36) :=
  propLogic33 _ _ Shared00.fact702 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact1054 : LocallyCompactSpace (sp36) :=
  propLogic33 _ _ Shared00.fact722 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact1055 : PrespectralSpace (sp36) :=
  propLogic33 _ _ Shared00.fact705 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact1056 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic31 _ _ Shared02.fact634 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact1057 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic31 _ _ Shared02.fact646 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact1058 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h2178 : Nonempty (sp59) := condition1041
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1059 : ¬(Finite (sp36)) :=
  propLogic31 _ _ Shared02.fact640 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact1060 : ¬(Countable (sp36)) :=
  propLogic31 _ _ Shared02.fact636 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact1061 : FirstCountableTopology (sp36) :=
  propLogic33 _ _ Shared02.fact642 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact1062 : SecondCountableTopology (sp36) :=
  propLogic33 _ _ Shared02.fact650 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact1063 : BaireSpace (sp36) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact1064 : T0Space (sp36) :=
  propLogic33 _ _ Shared02.fact656 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact1065 : ¬(T1Space (sp50)) :=
  have _h2193 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1040
  have _h2194 : Nonempty TopologyByExample.NatTopScottSpace := condition1014
  propLogic38 _ _ _ Shared03.fact1058 («conditional_rule.product-t1» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1066 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h2197 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1040
  have _h2198 : Nonempty TopologyByExample.NatTopScottSpace := condition1014
  propLogic67 _ _ _ Shared03.fact685 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1067 : ¬(T2Space (sp50)) :=
  have _h2201 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1040
  have _h2202 : Nonempty TopologyByExample.NatTopScottSpace := condition1014
  propLogic28 _ _ _ Shared03.fact702 («conditional_rule.product-t2» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1068 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h2205 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1040
  have _h2206 : Nonempty TopologyByExample.NatTopScottSpace := condition1014
  propLogic28 _ _ _ Shared03.fact688 («conditional_rule.product-noetherian» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1069 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h2209 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1040
  have _h2210 : Nonempty TopologyByExample.NatTopScottSpace := condition1014
  propLogic28 _ _ _ Shared03.fact655 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1070 : ¬(Finite (sp50)) :=
  have _h2213 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1040
  have _h2214 : Nonempty TopologyByExample.NatTopScottSpace := condition1014
  propLogic28 _ _ _ Shared03.fact679 («conditional_rule.product-finite» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1071 : ¬(Countable (sp50)) :=
  have _h2217 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1040
  have _h2218 : Nonempty TopologyByExample.NatTopScottSpace := condition1014
  propLogic28 _ _ _ Shared03.fact676 («conditional_rule.product-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1072 : SecondCountableTopology (sp50) :=
  propLogic13 _ _ _ Shared03.fact681 Shared03.fact1044 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1073 : TopologyByExample.TDSpace (sp56) :=
  propLogic33 _ _ Shared03.fact697 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1074 : ¬(T1Space (sp56)) :=
  have _h2225 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1040
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1075 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2228 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1040
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1076 : ¬(T2Space (sp56)) :=
  have _h2231 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1040
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1077 : TopologyByExample.DSpace (sp56) :=
  propLogic33 _ _ Shared02.fact41 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1078 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic33 _ _ Shared02.fact35 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1079 : TopologyByExample.SoberSpace (sp56) :=
  propLogic33 _ _ Shared02.fact34 («conditional_rule.open-extension-sober» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1080 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic31 _ _ Shared03.fact657 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1081 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic31 _ _ Shared03.fact690 («conditional_rule.open-extension-scott» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1082 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic31 _ _ Shared03.fact661 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1083 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic31 _ _ Shared03.fact660 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1084 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic33 _ _ Shared03.fact674 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1085 : CompactSpace (sp56) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1086 : LocallyCompactSpace (sp56) :=
  propLogic33 _ _ Shared03.fact673 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1087 : PrespectralSpace (sp56) :=
  propLogic33 _ _ Shared03.fact670 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1088 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic31 _ _ Shared03.fact666 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1089 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic31 _ _ Shared03.fact688 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1090 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2260 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1040
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1091 : ¬(Finite (sp56)) :=
  propLogic31 _ _ Shared03.fact679 («conditional_rule.open-extension-finite» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1092 : ¬(Countable (sp56)) :=
  propLogic31 _ _ Shared03.fact676 («conditional_rule.open-extension-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1093 : FirstCountableTopology (sp56) :=
  propLogic33 _ _ Shared03.fact682 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1094 : SecondCountableTopology (sp56) :=
  propLogic33 _ _ Shared03.fact681 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1095 : BaireSpace (sp56) :=
  propLogic33 _ _ Shared02.fact36 («conditional_rule.open-extension-baire» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1096 : T0Space (sp56) :=
  propLogic33 _ _ Shared03.fact699 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1097 : TopologyByExample.CoherentSpace Circle :=
  propLogic0 _ _ Shared03.fact1518 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle)))
private theorem fact1098 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
private theorem fact1099 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic35 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1100 : ¬(T1Space (sp35)) :=
  propLogic35 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1101 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic35 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1102 : ¬(T2Space (sp35)) :=
  propLogic35 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1103 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic29 _ _ _ Shared03.fact1298 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1104 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic29 _ _ _ Shared03.fact1306 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1105 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic29 _ _ _ Shared03.fact1304 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1106 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic35 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1107 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic29 _ _ _ Shared03.fact1302 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1108 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic29 _ _ _ Shared03.fact1290 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1109 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic29 _ _ _ Shared03.fact1292 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1110 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic32 _ _ _ Shared03.fact125 Shared03.fact1296 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1111 : ¬(CompactSpace (sp35)) :=
  propLogic29 _ _ _ Shared03.fact1294 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1112 : LocallyCompactSpace (sp35) :=
  propLogic32 _ _ _ Shared03.fact124 Shared03.fact1300 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1113 : PrespectralSpace (sp35) :=
  propLogic32 _ _ _ Shared03.fact623 Shared03.fact1295 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1114 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic32 _ _ _ Shared03.fact1181 Shared03.fact1293 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1115 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic29 _ _ _ Shared03.fact1301 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1116 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic35 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1117 : ¬(Finite (sp35)) :=
  propLogic35 _ _ _ Shared03.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1118 : ¬(Countable (sp35)) :=
  propLogic29 _ _ _ Shared03.fact1297 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1119 : FirstCountableTopology (sp35) :=
  propLogic32 _ _ _ Shared03.fact1045 Shared03.fact1299 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1120 : SecondCountableTopology (sp35) :=
  propLogic32 _ _ _ Shared03.fact1044 Shared03.fact1303 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1121 : BaireSpace (sp35) :=
  propLogic32 _ _ _ Shared02.fact450 Shared03.fact1291 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1122 : T0Space (sp35) :=
  propLogic32 _ _ _ Shared03.fact90 Shared03.fact1305 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1123 : TopologyByExample.TDSpace (sp64) :=
  propLogic32 _ _ _ Shared03.fact10 Shared03.fact506 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1124 : ¬(T1Space (sp64)) :=
  propLogic29 _ _ _ Shared03.fact507 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1125 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic29 _ _ _ Shared03.fact500 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1126 : ¬(T2Space (sp64)) :=
  propLogic29 _ _ _ Shared03.fact508 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1127 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic29 _ _ _ Shared03.fact497 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1128 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic29 _ _ _ Shared03.fact504 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1129 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic29 _ _ _ Shared03.fact505 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1130 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic35 _ _ _ Shared03.fact5 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1131 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic35 _ _ _ Shared03.fact42 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1132 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic35 _ _ _ Shared03.fact12 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1133 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic35 _ _ _ Shared03.fact11 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1134 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic32 _ _ _ Shared03.fact29 Shared03.fact495 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1135 : CompactSpace (sp64) :=
  propLogic32 _ _ _ Shared03.fact21 Shared03.fact492 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1136 : LocallyCompactSpace (sp64) :=
  propLogic32 _ _ _ Shared03.fact27 Shared03.fact494 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1137 : PrespectralSpace (sp64) :=
  propLogic32 _ _ _ Shared03.fact28 Shared03.fact493 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1138 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic32 _ _ _ Shared03.fact18 Shared03.fact491 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1139 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic35 _ _ _ Shared03.fact41 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1140 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic29 _ _ _ Shared03.fact510 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1141 : ¬(Finite (sp64)) :=
  propLogic35 _ _ _ Shared03.fact32 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1142 : ¬(Countable (sp64)) :=
  propLogic35 _ _ _ Shared03.fact30 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1143 : FirstCountableTopology (sp64) :=
  propLogic32 _ _ _ Shared03.fact36 Shared03.fact499 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1144 : SecondCountableTopology (sp64) :=
  propLogic32 _ _ _ Shared03.fact40 Shared03.fact502 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1145 : BaireSpace (sp64) :=
  propLogic32 _ _ _ Shared03.fact15 Shared03.fact488 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1146 : T0Space (sp64) :=
  propLogic32 _ _ _ Shared03.fact39 Shared03.fact503 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1147 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1148 : ¬(T1Space (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1149 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1150 : ¬(T2Space (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1151 : TopologyByExample.DSpace (sp65) :=
  propLogic32 _ _ _ Shared03.fact31 Shared03.fact1023 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1152 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic32 _ _ _ Shared03.fact47 Shared03.fact1025 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1153 : TopologyByExample.SoberSpace (sp65) :=
  propLogic32 _ _ _ Shared03.fact44 Shared03.fact1024 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1154 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic35 _ _ _ Shared03.fact5 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1155 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic35 _ _ _ Shared03.fact42 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1156 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic35 _ _ _ Shared03.fact12 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1157 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic35 _ _ _ Shared03.fact11 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1158 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic32 _ _ _ Shared03.fact29 Shared03.fact125 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1159 : CompactSpace (sp65) :=
  propLogic32 _ _ _ Shared03.fact21 Shared03.fact621 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1160 : LocallyCompactSpace (sp65) :=
  propLogic32 _ _ _ Shared03.fact27 Shared03.fact124 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1161 : PrespectralSpace (sp65) :=
  propLogic32 _ _ _ Shared03.fact28 Shared03.fact623 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1162 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic32 _ _ _ Shared03.fact18 Shared03.fact1181 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1163 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic35 _ _ _ Shared03.fact41 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1164 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic29 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1165 : ¬(Finite (sp65)) :=
  propLogic35 _ _ _ Shared03.fact32 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1166 : ¬(Countable (sp65)) :=
  propLogic35 _ _ _ Shared03.fact30 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1167 : FirstCountableTopology (sp65) :=
  propLogic32 _ _ _ Shared03.fact36 Shared03.fact1045 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1168 : SecondCountableTopology (sp65) :=
  propLogic32 _ _ _ Shared03.fact40 Shared03.fact1044 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1169 : BaireSpace (sp65) :=
  propLogic32 _ _ _ Shared03.fact15 Shared02.fact450 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1170 : T0Space (sp65) :=
  propLogic32 _ _ _ Shared03.fact39 Shared03.fact90 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1171 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1172 : ¬(T1Space (sp3)) :=
  propLogic41 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1173 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1174 : ¬(T2Space (sp3)) :=
  propLogic41 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1175 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic43 _ _ _ Shared01.fact614 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1176 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic43 _ _ _ fact1175 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1177 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic43 _ _ _ Shared01.fact637 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1178 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic43 _ _ _ fact1177 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1179 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic43 _ _ _ Shared01.fact627 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1180 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic43 _ _ _ fact1179 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1181 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic41 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1182 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic43 _ _ _ Shared02.fact1349 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1183 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic43 _ _ _ fact1182 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1184 : TopologyByExample.BSpace (sp19) :=
  propLogic45 _ _ _ Shared03.fact928 Shared02.fact1314 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1185 : TopologyByExample.BSpace (sp3) :=
  propLogic45 _ _ _ Shared03.fact122 fact1184 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1186 : TopologyByExample.CSpace (sp19) :=
  propLogic45 _ _ _ Shared03.fact932 Shared02.fact1319 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1187 : TopologyByExample.CSpace (sp3) :=
  propLogic45 _ _ _ Shared03.fact123 fact1186 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1188 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic45 _ _ _ Shared03.fact128 Shared02.fact1338 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1189 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic45 _ _ _ Shared03.fact125 fact1188 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1190 : ¬(CompactSpace (sp19)) :=
  propLogic41 _ _ _ Shared03.fact117 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1191 : ¬(CompactSpace (sp3)) :=
  propLogic43 _ _ _ fact1190 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1192 : LocallyCompactSpace (sp19) :=
  propLogic45 _ _ _ Shared03.fact127 Shared02.fact1346 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1193 : LocallyCompactSpace (sp3) :=
  propLogic45 _ _ _ Shared03.fact124 fact1192 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1194 : PrespectralSpace (sp19) :=
  propLogic45 _ _ _ Shared03.fact934 Shared02.fact1332 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1195 : PrespectralSpace (sp3) :=
  propLogic45 _ _ _ Shared03.fact623 fact1194 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1196 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic43 _ _ _ Shared02.fact1324 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1197 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic43 _ _ _ fact1196 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1198 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic41 _ _ _ Shared03.fact174 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1199 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic43 _ _ _ fact1198 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1200 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic41 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1201 : ¬(Finite (sp3)) :=
  propLogic41 _ _ _ Shared03.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1202 : Countable (sp19) :=
  propLogic45 _ _ _ Shared03.fact144 Shared01.fact612 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1203 : Countable (sp3) :=
  propLogic45 _ _ _ Shared03.fact143 fact1202 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1204 : FirstCountableTopology (sp19) :=
  propLogic45 _ _ _ Shared03.fact940 Shared02.fact1344 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1205 : FirstCountableTopology (sp3) :=
  propLogic45 _ _ _ Shared03.fact1045 fact1204 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1206 : SecondCountableTopology (sp19) :=
  propLogic45 _ _ _ Shared03.fact949 Shared02.fact1353 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1207 : SecondCountableTopology (sp3) :=
  propLogic45 _ _ _ Shared03.fact1044 fact1206 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1208 : BaireSpace (sp19) :=
  propLogic45 _ _ _ Shared03.fact930 Shared01.fact593 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1209 : BaireSpace (sp3) :=
  propLogic45 _ _ _ Shared02.fact450 fact1208 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1210 : T0Space (sp19) :=
  propLogic45 _ _ _ Shared03.fact198 Shared02.fact1358 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1211 : T0Space (sp3) :=
  propLogic45 _ _ _ Shared03.fact90 fact1210 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1212 : TopologyByExample.TDSpace (sp19) :=
  propLogic45 _ _ _ Shared03.fact954 Shared01.fact631 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1213 : ¬(T1Space (sp19)) :=
  propLogic41 _ _ _ Shared03.fact959 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1214 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic41 _ _ _ Shared03.fact946 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1215 : ¬(T2Space (sp19)) :=
  propLogic41 _ _ _ Shared03.fact964 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1216 : AlexandrovDiscrete (sp19) :=
  propLogic45 _ _ _ Shared03.fact126 fact411 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1217 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic41 _ _ _ Shared03.fact945 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1218 : ¬(Finite (sp19)) :=
  propLogic41 _ _ _ Shared03.fact938 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1219 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1220 : ¬(T1Space (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1221 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1222 : ¬(T2Space (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1223 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic43 _ _ _ Shared01.fact614 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1224 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic43 _ _ _ Shared01.fact637 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1225 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic43 _ _ _ Shared01.fact627 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1226 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic41 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1227 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic43 _ _ _ Shared02.fact1349 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1228 : TopologyByExample.BSpace (sp16) :=
  propLogic45 _ _ _ Shared03.fact122 Shared02.fact1314 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1229 : TopologyByExample.CSpace (sp16) :=
  propLogic45 _ _ _ Shared03.fact123 Shared02.fact1319 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1230 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic45 _ _ _ Shared03.fact125 Shared02.fact1338 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1231 : CompactSpace (sp16) :=
  propLogic45 _ _ _ Shared03.fact621 Shared02.fact1328 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1232 : LocallyCompactSpace (sp16) :=
  propLogic45 _ _ _ Shared03.fact124 Shared02.fact1346 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1233 : PrespectralSpace (sp16) :=
  propLogic45 _ _ _ Shared03.fact623 Shared02.fact1332 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1234 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic43 _ _ _ Shared02.fact1324 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1235 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic43 _ _ _ fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1236 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic41 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1237 : ¬(Finite (sp16)) :=
  propLogic41 _ _ _ Shared03.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1238 : Countable (sp16) :=
  propLogic45 _ _ _ Shared03.fact143 Shared01.fact612 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1239 : FirstCountableTopology (sp16) :=
  propLogic45 _ _ _ Shared03.fact1045 Shared02.fact1344 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1240 : SecondCountableTopology (sp16) :=
  propLogic45 _ _ _ Shared03.fact1044 Shared02.fact1353 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1241 : BaireSpace (sp16) :=
  propLogic45 _ _ _ Shared02.fact450 Shared01.fact593 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1242 : T0Space (sp16) :=
  propLogic45 _ _ _ Shared03.fact90 Shared02.fact1358 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1243 : TopologyByExample.TDSpace (sp34) :=
  propLogic33 _ _ fact484 («conditional_rule.closed-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1244 : Nonempty (sp58) := by
  have h2568 : Nonempty (CofiniteTopology ℕ) := condition556
  let : Nonempty (CofiniteTopology ℕ) := h2568
  have h2567 : Nonempty (sp58) := inferInstance
  exact h2567
private theorem fact1245 : ¬(T1Space (sp34)) :=
  have _h2569 : Nonempty (sp58) := condition1244
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1246 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h2572 : Nonempty (sp58) := condition1244
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1247 : ¬(T2Space (sp34)) :=
  have _h2575 : Nonempty (sp58) := condition1244
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1248 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic31 _ _ fact488 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1249 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic31 _ _ fact489 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1250 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic31 _ _ fact490 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1251 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic30 _ _ fact491 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1252 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic36 _ _ _ fact492 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1253 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic31 _ _ fact493 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1254 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic31 _ _ fact494 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1255 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic33 _ _ fact495 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1256 : CompactSpace (sp34) :=
  propLogic33 _ _ fact496 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1257 : LocallyCompactSpace (sp34) :=
  propLogic33 _ _ fact497 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1258 : PrespectralSpace (sp34) :=
  propLogic33 _ _ fact498 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1259 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic33 _ _ fact499 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1260 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic31 _ _ fact500 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1261 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h2604 : Nonempty (sp58) := condition1244
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1262 : ¬(Finite (sp34)) :=
  propLogic31 _ _ fact502 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1263 : Countable (sp34) :=
  propLogic33 _ _ fact503 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1264 : FirstCountableTopology (sp34) :=
  propLogic33 _ _ fact504 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1265 : SecondCountableTopology (sp34) :=
  propLogic33 _ _ fact505 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1266 : BaireSpace (sp34) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1267 : T0Space (sp34) :=
  propLogic33 _ _ fact507 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1268 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic35 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1269 : ¬(T1Space (sp49)) :=
  propLogic29 _ _ _ Shared03.fact242 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1270 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact238 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1271 : ¬(T2Space (sp49)) :=
  propLogic29 _ _ _ Shared03.fact243 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1272 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact233 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1273 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact237 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1274 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact240 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1275 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic35 _ _ _ Shared03.fact92 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1276 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact239 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1277 : TopologyByExample.BSpace (sp49) :=
  propLogic32 _ _ _ Shared03.fact122 Shared03.fact216 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1278 : TopologyByExample.CSpace (sp49) :=
  propLogic32 _ _ _ Shared03.fact123 Shared03.fact218 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1279 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic32 _ _ _ Shared03.fact125 Shared03.fact229 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1280 : CompactSpace (sp49) :=
  propLogic32 _ _ _ Shared03.fact621 Shared03.fact220 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1281 : LocallyCompactSpace (sp49) :=
  propLogic32 _ _ _ Shared03.fact124 Shared03.fact228 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1282 : PrespectralSpace (sp49) :=
  propLogic32 _ _ _ Shared03.fact623 Shared03.fact221 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1283 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic32 _ _ _ Shared03.fact1181 Shared03.fact219 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1284 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact224 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1285 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact244 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1286 : ¬(Finite (sp49)) :=
  propLogic29 _ _ _ Shared03.fact235 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1287 : Countable (sp49) :=
  propLogic32 _ _ _ Shared03.fact143 Shared03.fact232 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1288 : FirstCountableTopology (sp49) :=
  propLogic32 _ _ _ Shared03.fact1045 Shared03.fact236 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1289 : SecondCountableTopology (sp49) :=
  propLogic32 _ _ _ Shared03.fact1044 Shared03.fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1290 : BaireSpace (sp49) :=
  propLogic32 _ _ _ Shared02.fact450 Shared03.fact217 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1291 : T0Space (sp49) :=
  propLogic32 _ _ _ Shared03.fact90 Shared03.fact230 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1292 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic31 _ _ Shared02.fact1305 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1293 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)) := by
  have h2670 : Nonempty TopologyByExample.NatTopScottSpace := condition1014
  let : Nonempty TopologyByExample.NatTopScottSpace := h2670
  have h2669 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)) := inferInstance
  exact h2669
private theorem fact1294 : ¬(T1Space (sp17)) :=
  have _h2671 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)) := condition1293
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1295 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2674 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)) := condition1293
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1296 : ¬(T2Space (sp17)) :=
  have _h2677 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)) := condition1293
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1297 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic31 _ _ Shared02.fact1292 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1298 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic31 _ _ Shared02.fact1309 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1299 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic31 _ _ Shared02.fact1304 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1300 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic30 _ _ Shared02.fact1275 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1301 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic36 _ _ _ Shared02.fact1300 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1302 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic31 _ _ Shared02.fact1277 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1303 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic31 _ _ Shared02.fact1279 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1304 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic33 _ _ Shared02.fact1288 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1305 : CompactSpace (sp17) :=
  propLogic33 _ _ Shared02.fact1284 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1306 : LocallyCompactSpace (sp17) :=
  propLogic33 _ _ Shared02.fact1297 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1307 : PrespectralSpace (sp17) :=
  propLogic33 _ _ Shared02.fact1286 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1308 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic33 _ _ Shared02.fact1282 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1309 : TopologicalSpace.NoetherianSpace (sp17) :=
  propLogic33 _ _ Shared02.fact1298 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1310 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2706 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)) := condition1293
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1311 : ¬(Finite (sp17)) :=
  propLogic31 _ _ Shared02.fact1293 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1312 : Countable (sp17) :=
  propLogic33 _ _ Shared02.fact1290 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1313 : FirstCountableTopology (sp17) :=
  propLogic33 _ _ Shared02.fact1295 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1314 : SecondCountableTopology (sp17) :=
  propLogic33 _ _ Shared02.fact1302 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1315 : BaireSpace (sp17) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1316 : T0Space (sp17) :=
  propLogic33 _ _ Shared02.fact1307 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1317 : TopologyByExample.TDSpace (sp44) :=
  propLogic33 _ _ Shared03.fact838 («conditional_rule.closed-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1318 : Nonempty (sp61) := by
  have h2724 : Nonempty (CofiniteTopology ℕ) := condition556
  let : Nonempty (CofiniteTopology ℕ) := h2724
  have h2725 : Nonempty TopologyByExample.NatUpperSpace := condition557
  let : Nonempty TopologyByExample.NatUpperSpace := h2725
  have h2723 : Nonempty (sp61) := inferInstance
  exact h2723
private theorem fact1319 : ¬(T1Space (sp44)) :=
  have _h2726 : Nonempty (sp61) := condition1318
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1320 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h2729 : Nonempty (sp61) := condition1318
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1321 : ¬(T2Space (sp44)) :=
  have _h2732 : Nonempty (sp61) := condition1318
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1322 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic31 _ _ Shared03.fact828 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1323 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic31 _ _ Shared03.fact841 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1324 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic31 _ _ Shared03.fact837 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1325 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic30 _ _ Shared03.fact803 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1326 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic36 _ _ _ Shared03.fact835 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1327 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic31 _ _ Shared03.fact810 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1328 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic31 _ _ Shared03.fact816 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1329 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic33 _ _ Shared03.fact826 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1330 : CompactSpace (sp44) :=
  propLogic33 _ _ Shared03.fact821 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1331 : LocallyCompactSpace (sp44) :=
  propLogic33 _ _ Shared03.fact832 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1332 : PrespectralSpace (sp44) :=
  propLogic33 _ _ Shared03.fact823 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1333 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic33 _ _ Shared03.fact819 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1334 : TopologicalSpace.NoetherianSpace (sp44) :=
  propLogic33 _ _ Shared03.fact818 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1335 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h2761 : Nonempty (sp61) := condition1318
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1336 : ¬(Finite (sp44)) :=
  propLogic31 _ _ fact562 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1337 : Countable (sp44) :=
  propLogic33 _ _ Shared03.fact827 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1338 : FirstCountableTopology (sp44) :=
  propLogic33 _ _ Shared03.fact831 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1339 : SecondCountableTopology (sp44) :=
  propLogic33 _ _ Shared03.fact836 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1340 : BaireSpace (sp44) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1341 : T0Space (sp44) :=
  propLogic33 _ _ Shared03.fact840 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1342 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic31 _ _ Shared02.fact700 («conditional_rule.closed-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1343 : Nonempty (sp60) := by
  have h2779 : Nonempty (CofiniteTopology ℕ) := condition556
  let : Nonempty (CofiniteTopology ℕ) := h2779
  have h2780 : Nonempty TopologyByExample.NatTopScottSpace := condition1014
  let : Nonempty TopologyByExample.NatTopScottSpace := h2780
  have h2778 : Nonempty (sp60) := inferInstance
  exact h2778
private theorem fact1344 : ¬(T1Space (sp40)) :=
  have _h2781 : Nonempty (sp60) := condition1343
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp60)))
private theorem fact1345 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h2784 : Nonempty (sp60) := condition1343
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp60)))
private theorem fact1346 : ¬(T2Space (sp40)) :=
  have _h2787 : Nonempty (sp60) := condition1343
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp60)))
private theorem fact1347 : TopologyByExample.DSpace (sp40) :=
  propLogic33 _ _ Shared02.fact680 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1348 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic31 _ _ Shared02.fact706 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1349 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic31 _ _ Shared02.fact697 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1350 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic30 _ _ Shared02.fact875 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1351 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic36 _ _ _ Shared02.fact886 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1352 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic31 _ _ Shared02.fact876 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1353 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic31 _ _ Shared02.fact878 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1354 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic33 _ _ Shared02.fact881 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1355 : CompactSpace (sp40) :=
  propLogic33 _ _ Shared02.fact879 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1356 : LocallyCompactSpace (sp40) :=
  propLogic33 _ _ Shared02.fact885 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1357 : PrespectralSpace (sp40) :=
  propLogic33 _ _ Shared02.fact880 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1358 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic33 _ _ Shared02.fact670 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1359 : TopologicalSpace.NoetherianSpace (sp40) :=
  propLogic33 _ _ Shared02.fact669 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1360 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h2816 : Nonempty (sp60) := condition1343
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact1361 : ¬(Finite (sp40)) :=
  propLogic31 _ _ Shared02.fact883 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1362 : Countable (sp40) :=
  propLogic33 _ _ Shared02.fact882 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1363 : FirstCountableTopology (sp40) :=
  propLogic33 _ _ Shared02.fact685 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1364 : SecondCountableTopology (sp40) :=
  propLogic33 _ _ Shared02.fact694 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1365 : BaireSpace (sp40) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1366 : T0Space (sp40) :=
  propLogic33 _ _ Shared02.fact703 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1367 : TopologyByExample.TDSpace (sp63) :=
  propLogic33 _ _ Shared03.fact833 («conditional_rule.closed-extension-t-d» (X := (CofiniteTopology ℕ)))
private theorem fact1368 : ¬(T1Space (sp63)) :=
  have _h2833 : Nonempty (CofiniteTopology ℕ) := condition556
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (CofiniteTopology ℕ)))
private theorem fact1369 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2836 : Nonempty (CofiniteTopology ℕ) := condition556
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
private theorem fact1370 : ¬(T2Space (sp63)) :=
  have _h2839 : Nonempty (CofiniteTopology ℕ) := condition556
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (CofiniteTopology ℕ)))
private theorem fact1371 : TopologyByExample.DSpace (sp63) :=
  propLogic33 _ _ Shared03.fact805 («conditional_rule.closed-extension-d-space» (X := (CofiniteTopology ℕ)))
private theorem fact1372 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic31 _ _ Shared03.fact806 («conditional_rule.closed-extension-well-filtered» (X := (CofiniteTopology ℕ)))
private theorem fact1373 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic31 _ _ Shared03.fact807 («conditional_rule.closed-extension-sober» (X := (CofiniteTopology ℕ)))
private theorem fact1374 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic30 _ _ Shared03.fact801 («conditional_rule.closed-extension-alexandrov-reflection» (X := (CofiniteTopology ℕ)))
private theorem fact1375 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic36 _ _ _ Shared03.fact834 («conditional_rule.closed-extension-scott» (X := (CofiniteTopology ℕ)))
private theorem fact1376 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic31 _ _ Shared03.fact809 («conditional_rule.closed-extension-b-space» (X := (CofiniteTopology ℕ)))
private theorem fact1377 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic31 _ _ Shared03.fact808 («conditional_rule.closed-extension-c-space» (X := (CofiniteTopology ℕ)))
private theorem fact1378 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic33 _ _ Shared03.fact825 («conditional_rule.closed-extension-core-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1379 : CompactSpace (sp63) :=
  propLogic33 _ _ Shared03.fact820 («conditional_rule.closed-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1380 : LocallyCompactSpace (sp63) :=
  propLogic33 _ _ Shared03.fact824 («conditional_rule.closed-extension-locally-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1381 : PrespectralSpace (sp63) :=
  propLogic33 _ _ Shared03.fact822 («conditional_rule.closed-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
private theorem fact1382 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic33 _ _ Shared02.fact327 («conditional_rule.closed-extension-coherent» (X := (CofiniteTopology ℕ)))
private theorem fact1383 : TopologicalSpace.NoetherianSpace (sp63) :=
  propLogic33 _ _ Shared03.fact817 («conditional_rule.closed-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact1384 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2868 : Nonempty (CofiniteTopology ℕ) := condition556
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
private theorem fact1385 : ¬(Finite (sp63)) :=
  propLogic31 _ _ Shared03.fact866 («conditional_rule.closed-extension-finite» (X := (CofiniteTopology ℕ)))
private theorem fact1386 : Countable (sp63) :=
  propLogic33 _ _ Shared03.fact811 («conditional_rule.closed-extension-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1387 : FirstCountableTopology (sp63) :=
  propLogic33 _ _ Shared03.fact830 («conditional_rule.closed-extension-first-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1388 : SecondCountableTopology (sp63) :=
  propLogic33 _ _ Shared03.fact829 («conditional_rule.closed-extension-second-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1389 : BaireSpace (sp63) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (CofiniteTopology ℕ)))
private theorem fact1390 : T0Space (sp63) :=
  propLogic33 _ _ Shared03.fact839 («conditional_rule.closed-extension-t0» (X := (CofiniteTopology ℕ)))
private theorem fact1391 : TopologyByExample.TDSpace (sp45) :=
  propLogic32 _ _ _ Shared01.fact1583 Shared03.fact1536 («conditional_rule.sum-t-d» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1392 : T1Space (sp45) :=
  propLogic32 _ _ _ Shared01.fact1563 Shared03.fact1531 («conditional_rule.sum-t1» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1393 : TopologyByExample.KCSpace (sp45) :=
  propLogic32 _ _ _ Shared01.fact1573 Shared03.fact1518 («conditional_rule.sum-kc-space» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1394 : ¬(T2Space (sp45)) :=
  propLogic35 _ _ _ Shared01.fact1585 («conditional_rule.sum-t2» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1395 : TopologyByExample.DSpace (sp45) :=
  propLogic32 _ _ _ Shared01.fact1580 Shared03.fact1532 («conditional_rule.sum-d-space» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1396 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic32 _ _ _ Shared01.fact1576 Shared03.fact1519 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1397 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic35 _ _ _ Shared01.fact1582 («conditional_rule.sum-sober» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1398 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic29 _ _ _ Shared01.fact5 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1399 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic29 _ _ _ Shared01.fact27 («conditional_rule.sum-scott» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1400 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic29 _ _ _ Shared01.fact10 («conditional_rule.sum-b-space» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1401 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic29 _ _ _ Shared01.fact15 («conditional_rule.sum-c-space» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1402 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic35 _ _ _ Shared01.fact1579 («conditional_rule.sum-core-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1403 : CompactSpace (sp45) :=
  propLogic32 _ _ _ Shared01.fact1575 Shared03.fact1510 («conditional_rule.sum-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1404 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic35 _ _ _ Shared01.fact1578 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1405 : ¬(PrespectralSpace (sp45)) :=
  propLogic29 _ _ _ Shared01.fact9 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1406 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic32 _ _ _ Shared01.fact1574 fact1097 («conditional_rule.sum-coherent» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1407 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic29 _ _ _ Shared01.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1408 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic29 _ _ _ Shared01.fact8 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1409 : ¬(Finite (sp45)) :=
  propLogic29 _ _ _ fact1098 («conditional_rule.sum-finite» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1410 : ¬(Countable (sp45)) :=
  propLogic29 _ _ _ Shared03.fact1529 («conditional_rule.sum-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1411 : ¬(FirstCountableTopology (sp45)) :=
  propLogic35 _ _ _ Shared01.fact1577 («conditional_rule.sum-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1412 : ¬(SecondCountableTopology (sp45)) :=
  propLogic35 _ _ _ Shared01.fact1581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1413 : ¬(BaireSpace (sp45)) :=
  propLogic35 _ _ _ Shared01.fact1572 («conditional_rule.sum-baire» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1414 : T0Space (sp45) :=
  propLogic32 _ _ _ Shared01.fact1584 Shared03.fact1539 («conditional_rule.sum-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
-- 00000000000111110001000: sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared00.fact208, fact0, fact1, fact2, Shared00.fact177, Shared00.fact218, Shared00.fact204, Shared00.fact131, Shared00.fact196, Shared00.fact136, Shared00.fact140, Shared00.fact166, Shared00.fact153, Shared00.fact190, fact3, Shared00.fact147, Shared00.fact193, fact4, Shared00.fact181, Shared00.fact174, Shared00.fact184, Shared00.fact200, fact5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (587776 : Nat).testBit i.val) :=
  Core.mk_realises 587776 (dec_false Shared00.fact208) (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false Shared00.fact177) (dec_false Shared00.fact218) (dec_false Shared00.fact204) (dec_false Shared00.fact131) (dec_false Shared00.fact196) (dec_false Shared00.fact136) (dec_false Shared00.fact140) (dec_true Shared00.fact166) (dec_true Shared00.fact153) (dec_true Shared00.fact190) (dec_true fact3) (dec_true Shared00.fact147) (dec_false Shared00.fact193) (dec_false fact4) (dec_false Shared00.fact181) (dec_true Shared00.fact174) (dec_false Shared00.fact184) (dec_false Shared00.fact200) (dec_false fact5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587776 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared00.fact214, realises200⟩
-- 10000000000111110001000: sum(closed-ray-bounded-rationals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness201 : (TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises201 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (587777 : Nat).testBit i.val) :=
  Core.mk_realises 587777 (dec_true fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_true fact17) (dec_true fact18) (dec_true fact19) (dec_true fact20) (dec_true fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_true fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow201 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587777 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact29, realises201⟩
-- 00000000001101000000100: sum(real-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness233 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises233 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1059840 : Nat).testBit i.val) :=
  Core.mk_realises 1059840 (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_true fact40) (dec_true fact41) (dec_false fact42) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_true fact50) (dec_false fact51) (dec_false fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow233 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1059840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact53, realises233⟩
-- 00000000001111000000100: open-extension(sum(real-scott, product(closed-ray-omega-one, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness241 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact54, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises241 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1063936 : Nat).testBit i.val) :=
  Core.mk_realises 1063936 (dec_false fact54) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_true fact67) (dec_true fact68) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_false fact77) (dec_false fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow241 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1063936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact79, realises241⟩
-- 00000000011111100000100: sum(product(poset-two-zeros, nat-top-scott), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness259 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises259 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1080832 : Nat).testBit i.val) :=
  Core.mk_realises 1080832 (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact89) (dec_true fact90) (dec_true fact91) (dec_true fact92) (dec_true fact93) (dec_true fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_true fact100) (dec_false fact101) (dec_false fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow259 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1080832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact103, realises259⟩
-- 10000001011111100000100: sum(poset-two-zeros, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness260 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises260 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1080961 : Nat).testBit i.val) :=
  Core.mk_realises 1080961 (dec_true fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true fact111) (dec_false fact112) (dec_true fact113) (dec_true fact114) (dec_true fact115) (dec_true fact116) (dec_true fact117) (dec_true fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_true fact124) (dec_false fact125) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow260 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1080961 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact127, realises260⟩
-- 00000000001101010000100: sum(real-scott, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness285 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises285 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (1092608 : Nat).testBit i.val) :=
  Core.mk_realises 1092608 (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true fact138) (dec_true fact139) (dec_false fact140) (dec_true fact141) (dec_false fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow285 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092608 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact151, realises285⟩
-- 00000000001111010000100: open-extension(sum(real-scott, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness293 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) := ⟨fact152, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises293 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (1096704 : Nat).testBit i.val) :=
  Core.mk_realises 1096704 (dec_false fact152) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_true fact163) (dec_true fact164) (dec_true fact165) (dec_true fact166) (dec_false fact167) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_true fact173) (dec_false fact174) (dec_false fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow293 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact176, realises293⟩
-- 00000000011111111000100: sum(nat-top-scott, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness318 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises318 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1179136 : Nat).testBit i.val) :=
  Core.mk_realises 1179136 (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_true fact187) (dec_true fact188) (dec_true fact189) (dec_true fact190) (dec_true fact191) (dec_true fact192) (dec_true fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow318 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact200, realises318⟩
-- 10000001011111111000100: product(closed-ray-omega-one, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness319 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact869, Shared02.fact871, Shared02.fact863, Shared02.fact872, Shared02.fact859, Shared02.fact873, Shared02.fact867, Shared02.fact843, Shared02.fact865, Shared02.fact845, Shared02.fact850, Shared02.fact857, Shared02.fact854, Shared02.fact864, Shared02.fact856, Shared02.fact852, Shared02.fact851, Shared02.fact874, Shared02.fact860, Shared02.fact858, Shared02.fact862, Shared02.fact866, Shared02.fact848⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises319 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1179265 : Nat).testBit i.val) :=
  Core.mk_realises 1179265 (dec_true Shared02.fact869) (dec_false Shared02.fact871) (dec_false Shared02.fact863) (dec_false Shared02.fact872) (dec_false Shared02.fact859) (dec_false Shared02.fact873) (dec_false Shared02.fact867) (dec_true Shared02.fact843) (dec_false Shared02.fact865) (dec_true Shared02.fact845) (dec_true Shared02.fact850) (dec_true Shared02.fact857) (dec_true Shared02.fact854) (dec_true Shared02.fact864) (dec_true Shared02.fact856) (dec_true Shared02.fact852) (dec_true Shared02.fact851) (dec_false Shared02.fact874) (dec_false Shared02.fact860) (dec_false Shared02.fact858) (dec_true Shared02.fact862) (dec_false Shared02.fact866) (dec_false Shared02.fact848)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow319 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179265 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact870, realises319⟩
-- 00000000001101000000110: sum(real-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness345 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact220, fact221, fact223, fact224, fact225, fact226, fact227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises345 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3156992 : Nat).testBit i.val) :=
  Core.mk_realises 3156992 (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_true fact212) (dec_false fact213) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_false fact220) (dec_false fact221) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_true fact226) (dec_false fact227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow345 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3156992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact228, realises345⟩
-- 00000000001111000000110: open-extension(sum(real-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness353 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact229, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises353 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3161088 : Nat).testBit i.val) :=
  Core.mk_realises 3161088 (dec_false fact229) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_true fact241) (dec_true fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_true fact250) (dec_true fact251) (dec_false fact252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow353 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact253, realises353⟩
-- 00000000000111100000110: sum(nat-top-scott, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness363 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises363 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3176448 : Nat).testBit i.val) :=
  Core.mk_realises 3176448 (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_true fact265) (dec_true fact266) (dec_true fact267) (dec_true fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_true fact274) (dec_true fact275) (dec_false fact276)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow363 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact277, realises363⟩
-- 10000000000111100000110: product(cantor-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness364 : (TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact698, Shared03.fact701, Shared03.fact686, Shared03.fact703, Shared03.fact678, Shared03.fact704, Shared03.fact696, Shared03.fact659, Shared03.fact691, Shared03.fact662, Shared03.fact665, Shared03.fact675, Shared03.fact669, Shared03.fact687, Shared03.fact672, Shared03.fact667, Shared03.fact689, Shared03.fact705, Shared03.fact680, Shared03.fact677, Shared03.fact684, Shared03.fact693, Shared03.fact664⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises364 : Core.studyRow ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3176449 : Nat).testBit i.val) :=
  Core.mk_realises 3176449 (dec_true Shared03.fact698) (dec_false Shared03.fact701) (dec_false Shared03.fact686) (dec_false Shared03.fact703) (dec_false Shared03.fact678) (dec_false Shared03.fact704) (dec_false Shared03.fact696) (dec_false Shared03.fact659) (dec_false Shared03.fact691) (dec_false Shared03.fact662) (dec_false Shared03.fact665) (dec_true Shared03.fact675) (dec_true Shared03.fact669) (dec_true Shared03.fact687) (dec_true Shared03.fact672) (dec_false Shared03.fact667) (dec_false Shared03.fact689) (dec_false Shared03.fact705) (dec_false Shared03.fact680) (dec_false Shared03.fact677) (dec_true Shared03.fact684) (dec_true Shared03.fact693) (dec_false Shared03.fact664)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow364 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176449 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact700, realises364⟩
-- 00001000000111100000110: sum(nat-top-scott, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness365 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises365 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3176464 : Nat).testBit i.val) :=
  Core.mk_realises 3176464 (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_true fact290) (dec_true fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_true fact298) (dec_true fact299) (dec_false fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow365 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176464 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact301, realises365⟩
-- 10001000000111100000110: open-extension(product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness366 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨Shared02.fact655, Shared02.fact658, Shared02.fact645, Shared02.fact659, Shared02.fact639, Shared02.fact661, Shared02.fact653, Shared02.fact627, Shared02.fact649, Shared02.fact629, Shared02.fact633, fact302, fact303, fact304, fact305, Shared02.fact635, Shared02.fact647, Shared02.fact662, Shared02.fact641, Shared02.fact637, Shared02.fact643, Shared02.fact651, Shared02.fact631⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises366 : Core.studyRow (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3176465 : Nat).testBit i.val) :=
  Core.mk_realises 3176465 (dec_true Shared02.fact655) (dec_false Shared02.fact658) (dec_false Shared02.fact645) (dec_false Shared02.fact659) (dec_true Shared02.fact639) (dec_false Shared02.fact661) (dec_false Shared02.fact653) (dec_false Shared02.fact627) (dec_false Shared02.fact649) (dec_false Shared02.fact629) (dec_false Shared02.fact633) (dec_true fact302) (dec_true fact303) (dec_true fact304) (dec_true fact305) (dec_false Shared02.fact635) (dec_false Shared02.fact647) (dec_false Shared02.fact662) (dec_false Shared02.fact641) (dec_false Shared02.fact637) (dec_true Shared02.fact643) (dec_true Shared02.fact651) (dec_false Shared02.fact631)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow366 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176465 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared02.fact657, realises366⟩
-- 11001000000111100000110: product(cofinite-naturals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness367 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared02.fact654, Shared00.fact735, Shared00.fact721, Shared00.fact737, Shared02.fact638, Shared02.fact660, Shared02.fact652, Shared02.fact626, Shared02.fact648, Shared02.fact628, Shared02.fact632, Shared00.fact708, Shared00.fact702, Shared00.fact722, Shared00.fact705, Shared02.fact634, Shared02.fact646, Shared00.fact739, Shared02.fact640, Shared02.fact636, Shared02.fact642, Shared02.fact650, Shared02.fact630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises367 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3176467 : Nat).testBit i.val) :=
  Core.mk_realises 3176467 (dec_true Shared02.fact654) (dec_true Shared00.fact735) (dec_false Shared00.fact721) (dec_false Shared00.fact737) (dec_true Shared02.fact638) (dec_false Shared02.fact660) (dec_false Shared02.fact652) (dec_false Shared02.fact626) (dec_false Shared02.fact648) (dec_false Shared02.fact628) (dec_false Shared02.fact632) (dec_true Shared00.fact708) (dec_true Shared00.fact702) (dec_true Shared00.fact722) (dec_true Shared00.fact705) (dec_false Shared02.fact634) (dec_false Shared02.fact646) (dec_false Shared00.fact739) (dec_false Shared02.fact640) (dec_false Shared02.fact636) (dec_true Shared02.fact642) (dec_true Shared02.fact650) (dec_false Shared02.fact630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow367 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176467 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact656, realises367⟩
-- 00000000000101110000110: sum(nat-top-scott, sum(nat-upper-alexandrov, product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness403 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) := ⟨fact306, fact307, fact308, fact309, fact311, fact313, fact315, fact316, fact318, fact320, fact322, fact324, fact326, fact328, fact330, fact332, fact334, fact335, fact336, fact338, fact340, fact342, fact344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises403 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (3205120 : Nat).testBit i.val) :=
  Core.mk_realises 3205120 (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact311) (dec_false fact313) (dec_false fact315) (dec_false fact316) (dec_false fact318) (dec_false fact320) (dec_false fact322) (dec_true fact324) (dec_false fact326) (dec_true fact328) (dec_true fact330) (dec_true fact332) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact338) (dec_true fact340) (dec_true fact342) (dec_false fact344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow403 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))), inferInstance, fact346, realises403⟩
-- 10000000000101110000110: sum(nat-upper-alexandrov, product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness404 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) := ⟨fact347, fact348, fact349, fact350, fact310, fact312, fact314, fact351, fact317, fact319, fact321, fact323, fact325, fact327, fact329, fact331, fact333, fact352, fact353, fact337, fact339, fact341, fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises404 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))) = (fun i ↦ (3205121 : Nat).testBit i.val) :=
  Core.mk_realises 3205121 (dec_true fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact310) (dec_false fact312) (dec_false fact314) (dec_false fact351) (dec_false fact317) (dec_false fact319) (dec_false fact321) (dec_true fact323) (dec_false fact325) (dec_true fact327) (dec_true fact329) (dec_true fact331) (dec_false fact333) (dec_false fact352) (dec_false fact353) (dec_false fact337) (dec_true fact339) (dec_true fact341) (dec_false fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow404 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205121 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))), inferInstance, fact345, realises404⟩
-- 10000000000111110000110: sum(cantor-set, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness412 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises412 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3209217 : Nat).testBit i.val) :=
  Core.mk_realises 3209217 (dec_true fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_true fact366) (dec_true fact367) (dec_true fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_true fact374) (dec_true fact375) (dec_false fact376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow412 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209217 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact377, realises412⟩
-- 00000000011101100001110: sum(sum(nat-top-scott, khalimsky-line), sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness440 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact398, fact399, fact400, fact401⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises440 : Core.studyRow (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3698176 : Nat).testBit i.val) :=
  Core.mk_realises 3698176 (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_true fact387) (dec_true fact388) (dec_true fact389) (dec_false fact390) (dec_true fact391) (dec_true fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact398) (dec_true fact399) (dec_true fact400) (dec_false fact401)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow440 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698176 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact402, realises440⟩
-- 10000001011101100001110: sum(khalimsky-line, sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness441 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises441 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3698305 : Nat).testBit i.val) :=
  Core.mk_realises 3698305 (dec_true fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_true fact413) (dec_false fact414) (dec_true fact415) (dec_true fact416) (dec_true fact417) (dec_false fact418) (dec_true fact419) (dec_true fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_true fact426) (dec_true fact427) (dec_false fact428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow441 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698305 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact429, realises441⟩
-- 00000000011111100001110: sum(nat-top-scott, sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness450 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact447, fact448, fact449, fact450, fact451, fact452, fact453⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises450 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3702272 : Nat).testBit i.val) :=
  Core.mk_realises 3702272 (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_true fact439) (dec_true fact440) (dec_true fact441) (dec_true fact442) (dec_true fact443) (dec_true fact444) (dec_false fact445) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_true fact450) (dec_true fact451) (dec_true fact452) (dec_false fact453)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow450 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact454, realises450⟩
-- 10000001011111100001110: sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness451 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact403, fact455, fact456, fact457, Shared02.fact1340, Shared02.fact1360, Shared02.fact1355, fact412, Shared02.fact1350, Shared02.fact1315, Shared02.fact1320, Shared02.fact1339, Shared02.fact1329, Shared02.fact1347, Shared02.fact1333, Shared02.fact1325, fact446, fact458, fact459, fact397, Shared02.fact1345, Shared02.fact1354, Shared02.fact1316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises451 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3702401 : Nat).testBit i.val) :=
  Core.mk_realises 3702401 (dec_true fact403) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false Shared02.fact1340) (dec_false Shared02.fact1360) (dec_false Shared02.fact1355) (dec_true fact412) (dec_false Shared02.fact1350) (dec_true Shared02.fact1315) (dec_true Shared02.fact1320) (dec_true Shared02.fact1339) (dec_true Shared02.fact1329) (dec_true Shared02.fact1347) (dec_true Shared02.fact1333) (dec_false Shared02.fact1325) (dec_false fact446) (dec_false fact458) (dec_false fact459) (dec_true fact397) (dec_true Shared02.fact1345) (dec_true Shared02.fact1354) (dec_false Shared02.fact1316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow451 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702401 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, Shared02.fact1359, realises451⟩
-- 00000000000111110001110: sum(closed-ray-bounded-rationals, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness478 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises478 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3733504 : Nat).testBit i.val) :=
  Core.mk_realises 3733504 (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_true fact471) (dec_true fact472) (dec_true fact473) (dec_true fact474) (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_true fact479) (dec_true fact480) (dec_true fact481) (dec_false fact482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow478 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733504 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact483, realises478⟩
-- 10000000000111110001110: sum(cofinite-naturals, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness479 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) := ⟨fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises479 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (3733505 : Nat).testBit i.val) :=
  Core.mk_realises 3733505 (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_true fact495) (dec_true fact496) (dec_true fact497) (dec_true fact498) (dec_true fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_true fact503) (dec_true fact504) (dec_true fact505) (dec_false fact506)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow479 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733505 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact507, realises479⟩
-- 00000000011111110001110: sum(nat-top-scott, sum(nat-upper-alexandrov, closed-ray-bounded-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness484 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) := ⟨fact508, fact509, fact510, fact511, fact513, fact515, fact517, fact518, fact520, fact522, fact524, fact526, fact528, fact530, fact532, fact534, fact536, fact537, fact538, fact540, fact542, fact544, fact546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises484 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) = (fun i ↦ (3735040 : Nat).testBit i.val) :=
  Core.mk_realises 3735040 (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact513) (dec_false fact515) (dec_false fact517) (dec_false fact518) (dec_false fact520) (dec_true fact522) (dec_true fact524) (dec_true fact526) (dec_true fact528) (dec_true fact530) (dec_true fact532) (dec_true fact534) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_true fact540) (dec_true fact542) (dec_true fact544) (dec_false fact546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow484 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))), inferInstance, fact548, realises484⟩
-- 10000001011111110001110: sum(nat-upper-alexandrov, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness485 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) := ⟨fact549, fact550, fact551, fact552, fact512, fact514, fact516, fact553, fact519, fact521, fact523, fact525, fact527, fact529, fact531, fact533, fact535, fact554, fact555, fact539, fact541, fact543, fact545⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises485 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (3735169 : Nat).testBit i.val) :=
  Core.mk_realises 3735169 (dec_true fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact512) (dec_false fact514) (dec_false fact516) (dec_true fact553) (dec_false fact519) (dec_true fact521) (dec_true fact523) (dec_true fact525) (dec_true fact527) (dec_true fact529) (dec_true fact531) (dec_true fact533) (dec_false fact535) (dec_false fact554) (dec_false fact555) (dec_true fact539) (dec_true fact541) (dec_true fact543) (dec_false fact545)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow485 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735169 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact547, realises485⟩
-- 10000000000111111001110: product(cofinite-naturals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness489 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact838, fact558, fact559, fact560, Shared03.fact828, Shared03.fact841, Shared03.fact837, Shared03.fact803, Shared03.fact835, Shared03.fact810, Shared03.fact816, Shared03.fact826, Shared03.fact821, Shared03.fact832, Shared03.fact823, Shared03.fact819, Shared03.fact818, fact561, fact562, Shared03.fact827, Shared03.fact831, Shared03.fact836, Shared03.fact815⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises489 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  Core.mk_realises 3799041 (dec_true Shared03.fact838) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false Shared03.fact828) (dec_false Shared03.fact841) (dec_false Shared03.fact837) (dec_false Shared03.fact803) (dec_false Shared03.fact835) (dec_false Shared03.fact810) (dec_false Shared03.fact816) (dec_true Shared03.fact826) (dec_true Shared03.fact821) (dec_true Shared03.fact832) (dec_true Shared03.fact823) (dec_true Shared03.fact819) (dec_true Shared03.fact818) (dec_false fact561) (dec_false fact562) (dec_true Shared03.fact827) (dec_true Shared03.fact831) (dec_true Shared03.fact836) (dec_false Shared03.fact815)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow489 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact840, realises489⟩
-- 00001000000111111001110: product(cofinite-naturals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness490 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared02.fact700, Shared02.fact887, Shared02.fact884, Shared02.fact888, Shared02.fact680, Shared02.fact706, Shared02.fact697, Shared02.fact875, Shared02.fact886, Shared02.fact876, Shared02.fact878, Shared02.fact881, Shared02.fact879, Shared02.fact885, Shared02.fact880, Shared02.fact670, Shared02.fact669, Shared02.fact889, Shared02.fact883, Shared02.fact882, Shared02.fact685, Shared02.fact694, Shared02.fact877⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises490 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  Core.mk_realises 3799056 (dec_false Shared02.fact700) (dec_false Shared02.fact887) (dec_false Shared02.fact884) (dec_false Shared02.fact888) (dec_true Shared02.fact680) (dec_false Shared02.fact706) (dec_false Shared02.fact697) (dec_false Shared02.fact875) (dec_false Shared02.fact886) (dec_false Shared02.fact876) (dec_false Shared02.fact878) (dec_true Shared02.fact881) (dec_true Shared02.fact879) (dec_true Shared02.fact885) (dec_true Shared02.fact880) (dec_true Shared02.fact670) (dec_true Shared02.fact669) (dec_false Shared02.fact889) (dec_false Shared02.fact883) (dec_true Shared02.fact882) (dec_true Shared02.fact685) (dec_true Shared02.fact694) (dec_false Shared02.fact877)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow490 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared02.fact703, realises490⟩
-- 10001000000111111001110: open-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness491 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := ⟨Shared02.fact546, Shared02.fact548, Shared02.fact541, Shared02.fact549, Shared02.fact538, Shared02.fact550, Shared02.fact545, Shared02.fact530, Shared02.fact543, Shared02.fact531, Shared02.fact533, Shared02.fact536, fact563, Shared02.fact542, Shared02.fact535, Shared02.fact534, fact564, Shared02.fact551, Shared02.fact539, Shared02.fact537, Shared02.fact540, Shared02.fact544, Shared02.fact532⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises491 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  Core.mk_realises 3799057 (dec_true Shared02.fact546) (dec_false Shared02.fact548) (dec_false Shared02.fact541) (dec_false Shared02.fact549) (dec_true Shared02.fact538) (dec_false Shared02.fact550) (dec_false Shared02.fact545) (dec_false Shared02.fact530) (dec_false Shared02.fact543) (dec_false Shared02.fact531) (dec_false Shared02.fact533) (dec_true Shared02.fact536) (dec_true fact563) (dec_true Shared02.fact542) (dec_true Shared02.fact535) (dec_true Shared02.fact534) (dec_true fact564) (dec_false Shared02.fact551) (dec_false Shared02.fact539) (dec_true Shared02.fact537) (dec_true Shared02.fact540) (dec_true Shared02.fact544) (dec_false Shared02.fact532)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow491 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℕ)), inferInstance, Shared02.fact547, realises491⟩
-- 11001000000111111001110: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness492 : (TopologyByExample.TDSpace (CofiniteTopology ℕ)) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℕ))) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ)) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (LocallyCompactSpace (CofiniteTopology ℕ)) ∧ (PrespectralSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℕ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) ∧ (Countable (CofiniteTopology ℕ)) ∧ (FirstCountableTopology (CofiniteTopology ℕ)) ∧ (SecondCountableTopology (CofiniteTopology ℕ)) ∧ (¬(BaireSpace (CofiniteTopology ℕ))) := ⟨Shared03.fact833, Shared03.fact804, Shared03.fact870, Shared03.fact882, Shared03.fact805, Shared03.fact806, Shared03.fact807, Shared03.fact801, Shared03.fact834, Shared03.fact809, Shared03.fact808, Shared03.fact825, Shared03.fact820, Shared03.fact824, Shared03.fact822, Shared02.fact327, Shared03.fact817, Shared03.fact886, Shared03.fact866, Shared03.fact811, Shared03.fact830, Shared03.fact829, Shared03.fact814⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises492 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  Core.mk_realises 3799059 (dec_true Shared03.fact833) (dec_true Shared03.fact804) (dec_false Shared03.fact870) (dec_false Shared03.fact882) (dec_true Shared03.fact805) (dec_false Shared03.fact806) (dec_false Shared03.fact807) (dec_false Shared03.fact801) (dec_false Shared03.fact834) (dec_false Shared03.fact809) (dec_false Shared03.fact808) (dec_true Shared03.fact825) (dec_true Shared03.fact820) (dec_true Shared03.fact824) (dec_true Shared03.fact822) (dec_true Shared02.fact327) (dec_true Shared03.fact817) (dec_false Shared03.fact886) (dec_false Shared03.fact866) (dec_true Shared03.fact811) (dec_true Shared03.fact830) (dec_true Shared03.fact829) (dec_false Shared03.fact814)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow492 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, Shared03.fact839, realises492⟩
-- 00001100000000000000001: sum(cocountable-reals, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness504 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) := ⟨fact565, fact566, fact567, fact570, fact573, fact577, fact578, fact582, fact585, fact588, fact589, fact592, fact595, fact598, fact600, fact601, fact603, fact606, fact607, fact610, fact614, fact616, fact618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises504 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  Core.mk_realises 4194352 (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact570) (dec_true fact573) (dec_true fact577) (dec_false fact578) (dec_false fact582) (dec_false fact585) (dec_false fact588) (dec_false fact589) (dec_false fact592) (dec_false fact595) (dec_false fact598) (dec_false fact600) (dec_false fact601) (dec_false fact603) (dec_false fact606) (dec_false fact607) (dec_false fact610) (dec_false fact614) (dec_false fact616) (dec_true fact618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow504 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact619, realises504⟩
-- 10001100000000000000001: closed-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness505 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact621, fact624, fact625, fact626, fact628, fact630, fact632, fact634, fact636, fact638, fact640, fact642, fact644, fact646, fact648, fact650, fact652, fact653, fact655, fact657, fact659, fact661, fact662⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises505 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  Core.mk_realises 4194353 (dec_true fact621) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_true fact628) (dec_true fact630) (dec_false fact632) (dec_false fact634) (dec_false fact636) (dec_false fact638) (dec_false fact640) (dec_false fact642) (dec_false fact644) (dec_false fact646) (dec_false fact648) (dec_false fact650) (dec_false fact652) (dec_false fact653) (dec_false fact655) (dec_false fact657) (dec_false fact659) (dec_false fact661) (dec_true fact662)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow505 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact664, realises505⟩
-- 11001100000000000000001: sum(telophase, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness506 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact620, fact665, fact666, fact667, fact627, fact629, fact631, fact633, fact635, fact637, fact639, fact641, fact643, fact645, fact647, fact649, fact651, fact668, fact654, fact656, fact658, fact660, fact669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises506 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  Core.mk_realises 4194355 (dec_true fact620) (dec_true fact665) (dec_false fact666) (dec_false fact667) (dec_true fact627) (dec_true fact629) (dec_false fact631) (dec_false fact633) (dec_false fact635) (dec_false fact637) (dec_false fact639) (dec_false fact641) (dec_false fact643) (dec_false fact645) (dec_false fact647) (dec_false fact649) (dec_false fact651) (dec_false fact668) (dec_false fact654) (dec_false fact656) (dec_false fact658) (dec_false fact660) (dec_true fact669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow506 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact663, realises506⟩
-- 00001100000010000000001: open-extension(sum(cocountable-reals, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness518 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact670, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises518 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  Core.mk_realises 4198448 (dec_false fact670) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_true fact676) (dec_true fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_true fact694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow518 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact695, realises518⟩
-- 10001100000010000000001: open-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness519 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises519 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  Core.mk_realises 4198449 (dec_true fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_true fact700) (dec_true fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_true fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow519 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact719, realises519⟩
-- 00001100000000010000001: sum(spec-reals, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness583 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises583 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  Core.mk_realises 4227120 (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_true fact724) (dec_true fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_true fact743)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow583 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact744, realises583⟩
-- 10001100000000010000001: closed-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness584 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises584 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  Core.mk_realises 4227121 (dec_true fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_true fact749) (dec_true fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_true fact767)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow584 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact768, realises584⟩
-- 11001100000000010000001: sum(opc-arens-fort, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness585 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises585 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  Core.mk_realises 4227123 (dec_true fact769) (dec_true fact770) (dec_false fact771) (dec_false fact772) (dec_true fact773) (dec_true fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_true fact791)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow585 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact792, realises585⟩
-- 11101100000000010000001: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness586 : (TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Countable (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (BaireSpace (TopologyByExample.CocountableTopology ℝ)) := ⟨fact583, fact571, fact575, fact569, fact572, fact576, fact568, fact581, fact584, fact587, fact586, fact591, fact594, fact597, fact599, fact735, fact602, fact605, fact593, fact609, fact613, fact615, fact617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises586 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  Core.mk_realises 4227127 (dec_true fact583) (dec_true fact571) (dec_true fact575) (dec_false fact569) (dec_true fact572) (dec_true fact576) (dec_false fact568) (dec_false fact581) (dec_false fact584) (dec_false fact587) (dec_false fact586) (dec_false fact591) (dec_false fact594) (dec_false fact597) (dec_false fact599) (dec_true fact735) (dec_false fact602) (dec_false fact605) (dec_false fact593) (dec_false fact609) (dec_false fact613) (dec_false fact615) (dec_true fact617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow586 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact590, realises586⟩
-- 00001100000010010000001: open-extension(sum(spec-reals, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness600 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact793, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises600 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  Core.mk_realises 4231216 (dec_false fact793) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_true fact799) (dec_true fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_true fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_true fact817)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow600 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact818, realises600⟩
-- 10001100000010010000001: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness601 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises601 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  Core.mk_realises 4231217 (dec_true fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_true fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_true fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow601 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact842, realises601⟩
-- 00000000000111110001001: closed-extension(sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness732 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared00.fact209, Shared00.fact216, Shared00.fact188, Shared00.fact217, Shared00.fact178, Shared00.fact219, Shared00.fact205, Shared00.fact132, Shared00.fact197, Shared00.fact137, Shared00.fact141, Shared00.fact167, Shared00.fact154, Shared00.fact191, fact843, Shared00.fact148, Shared00.fact194, Shared00.fact220, Shared00.fact182, Shared00.fact175, Shared00.fact185, Shared00.fact201, Shared00.fact138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises732 : Core.studyRow (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4782080 : Nat).testBit i.val) :=
  Core.mk_realises 4782080 (dec_false Shared00.fact209) (dec_false Shared00.fact216) (dec_false Shared00.fact188) (dec_false Shared00.fact217) (dec_false Shared00.fact178) (dec_false Shared00.fact219) (dec_false Shared00.fact205) (dec_false Shared00.fact132) (dec_false Shared00.fact197) (dec_false Shared00.fact137) (dec_false Shared00.fact141) (dec_true Shared00.fact167) (dec_true Shared00.fact154) (dec_true Shared00.fact191) (dec_true fact843) (dec_true Shared00.fact148) (dec_false Shared00.fact194) (dec_false Shared00.fact220) (dec_false Shared00.fact182) (dec_true Shared00.fact175) (dec_false Shared00.fact185) (dec_false Shared00.fact201) (dec_true Shared00.fact138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow732 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, Shared00.fact215, realises732⟩
-- 10000000000111110001001: closed-extension(sum(closed-ray-bounded-rationals, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness733 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact844, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises733 : Core.studyRow (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4782081 : Nat).testBit i.val) :=
  Core.mk_realises 4782081 (dec_true fact844) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856) (dec_true fact857) (dec_true fact858) (dec_true fact859) (dec_true fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864) (dec_false fact865) (dec_false fact866) (dec_true fact867)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow733 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782081 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact868, realises733⟩
-- 00000000001101000000101: closed-extension(sum(real-scott, product(closed-ray-omega-one, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness765 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises765 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (5254144 : Nat).testBit i.val) :=
  Core.mk_realises 5254144 (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_true fact879) (dec_true fact880) (dec_false fact881) (dec_true fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889) (dec_false fact890) (dec_true fact891)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow765 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact892, realises765⟩
-- 00000000000111100000101: sum(nat-top-scott, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness795 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises795 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5273600 : Nat).testBit i.val) :=
  Core.mk_realises 5273600 (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_true fact904) (dec_true fact905) (dec_true fact906) (dec_true fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_false fact914) (dec_true fact915)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow795 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact916, realises795⟩
-- 10000000000111100000101: product(closed-ray-omega-one, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness796 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared01.fact685, Shared01.fact688, Shared01.fact671, Shared01.fact690, Shared01.fact665, Shared01.fact691, Shared01.fact682, Shared01.fact647, Shared01.fact675, Shared01.fact648, Shared01.fact651, Shared01.fact661, Shared01.fact654, Shared01.fact672, Shared01.fact657, Shared01.fact652, Shared01.fact674, Shared01.fact692, Shared01.fact667, Shared01.fact663, Shared01.fact669, Shared01.fact678, Shared01.fact650⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises796 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273601 : Nat).testBit i.val) :=
  Core.mk_realises 5273601 (dec_true Shared01.fact685) (dec_false Shared01.fact688) (dec_false Shared01.fact671) (dec_false Shared01.fact690) (dec_false Shared01.fact665) (dec_false Shared01.fact691) (dec_false Shared01.fact682) (dec_false Shared01.fact647) (dec_false Shared01.fact675) (dec_false Shared01.fact648) (dec_false Shared01.fact651) (dec_true Shared01.fact661) (dec_true Shared01.fact654) (dec_true Shared01.fact672) (dec_true Shared01.fact657) (dec_false Shared01.fact652) (dec_false Shared01.fact674) (dec_false Shared01.fact692) (dec_false Shared01.fact667) (dec_false Shared01.fact663) (dec_true Shared01.fact669) (dec_false Shared01.fact678) (dec_true Shared01.fact650)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow796 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273601 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared01.fact686, realises796⟩
-- 00000000011111100000101: sum(nat-top-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness804 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises804 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5275136 : Nat).testBit i.val) :=
  Core.mk_realises 5275136 (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_true fact926) (dec_true fact927) (dec_true fact928) (dec_true fact929) (dec_true fact930) (dec_true fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_false fact938) (dec_true fact939)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow804 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact940, realises804⟩
-- 10000001011111100000101: product(closed-ray-omega-one, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness805 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared03.fact756, Shared03.fact759, Shared03.fact745, Shared03.fact761, Shared03.fact735, Shared03.fact762, Shared03.fact753, Shared03.fact707, Shared03.fact749, Shared03.fact710, Shared03.fact719, Shared03.fact730, Shared03.fact723, Shared03.fact746, Shared03.fact727, Shared03.fact720, Shared03.fact748, Shared03.fact769, Shared03.fact738, Shared03.fact733, Shared03.fact741, Shared03.fact751, Shared03.fact717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises805 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275265 : Nat).testBit i.val) :=
  Core.mk_realises 5275265 (dec_true Shared03.fact756) (dec_false Shared03.fact759) (dec_false Shared03.fact745) (dec_false Shared03.fact761) (dec_false Shared03.fact735) (dec_false Shared03.fact762) (dec_false Shared03.fact753) (dec_true Shared03.fact707) (dec_false Shared03.fact749) (dec_true Shared03.fact710) (dec_true Shared03.fact719) (dec_true Shared03.fact730) (dec_true Shared03.fact723) (dec_true Shared03.fact746) (dec_true Shared03.fact727) (dec_false Shared03.fact720) (dec_false Shared03.fact748) (dec_false Shared03.fact769) (dec_false Shared03.fact738) (dec_false Shared03.fact733) (dec_true Shared03.fact741) (dec_false Shared03.fact751) (dec_true Shared03.fact717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow805 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275265 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared03.fact757, realises805⟩
-- 00000000001101010000101: closed-extension(sum(real-scott, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness834 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises834 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5286912 : Nat).testBit i.val) :=
  Core.mk_realises 5286912 (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_true fact951) (dec_true fact952) (dec_false fact953) (dec_true fact954) (dec_false fact955) (dec_true fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_true fact961) (dec_false fact962) (dec_true fact963)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow834 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact964, realises834⟩
-- 00000000011111111000101: product(closed-ray-omega-one, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness880 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared00.fact670, Shared00.fact673, Shared00.fact663, Shared00.fact675, Shared00.fact652, Shared00.fact676, Shared00.fact669, Shared00.fact626, Shared00.fact665, Shared00.fact629, Shared00.fact636, Shared00.fact647, Shared00.fact641, Shared00.fact664, Shared00.fact644, Shared00.fact639, Shared00.fact638, Shared00.fact683, Shared00.fact655, Shared00.fact650, Shared00.fact659, Shared00.fact667, Shared00.fact634⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises880 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5373440 : Nat).testBit i.val) :=
  Core.mk_realises 5373440 (dec_false Shared00.fact670) (dec_false Shared00.fact673) (dec_false Shared00.fact663) (dec_false Shared00.fact675) (dec_false Shared00.fact652) (dec_false Shared00.fact676) (dec_false Shared00.fact669) (dec_false Shared00.fact626) (dec_false Shared00.fact665) (dec_true Shared00.fact629) (dec_true Shared00.fact636) (dec_true Shared00.fact647) (dec_true Shared00.fact641) (dec_true Shared00.fact664) (dec_true Shared00.fact644) (dec_true Shared00.fact639) (dec_true Shared00.fact638) (dec_false Shared00.fact683) (dec_false Shared00.fact655) (dec_false Shared00.fact650) (dec_true Shared00.fact659) (dec_false Shared00.fact667) (dec_true Shared00.fact634)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow880 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373440 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared00.fact671, realises880⟩
-- 10000001011111111000101: closed-ray-omega-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness881 : (TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoherentSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := ⟨Shared03.fact754, Shared03.fact758, Shared03.fact744, Shared03.fact760, Shared03.fact734, Shared03.fact743, Shared03.fact752, Shared03.fact706, Shared03.fact736, Shared03.fact708, Shared03.fact718, Shared03.fact729, Shared03.fact721, Shared03.fact728, Shared03.fact725, Shared02.fact286, Shared03.fact724, Shared03.fact768, Shared03.fact737, Shared03.fact732, Shared03.fact739, Shared03.fact750, Shared03.fact711⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises881 : Core.studyRow (Topology.WithUpperSet TopologyByExample.OmegaOne) = (fun i ↦ (5373569 : Nat).testBit i.val) :=
  Core.mk_realises 5373569 (dec_true Shared03.fact754) (dec_false Shared03.fact758) (dec_false Shared03.fact744) (dec_false Shared03.fact760) (dec_false Shared03.fact734) (dec_false Shared03.fact743) (dec_false Shared03.fact752) (dec_true Shared03.fact706) (dec_false Shared03.fact736) (dec_true Shared03.fact708) (dec_true Shared03.fact718) (dec_true Shared03.fact729) (dec_true Shared03.fact721) (dec_true Shared03.fact728) (dec_true Shared03.fact725) (dec_true Shared02.fact286) (dec_true Shared03.fact724) (dec_false Shared03.fact768) (dec_false Shared03.fact737) (dec_false Shared03.fact732) (dec_true Shared03.fact739) (dec_false Shared03.fact750) (dec_true Shared03.fact711)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow881 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373569 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpperSet TopologyByExample.OmegaOne), inferInstance, Shared03.fact742, realises881⟩
-- 00000000001101000000111: closed-extension(sum(real-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness912 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises912 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7351296 : Nat).testBit i.val) :=
  Core.mk_realises 7351296 (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_true fact975) (dec_true fact976) (dec_false fact977) (dec_true fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_true fact985) (dec_true fact986) (dec_true fact987)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow912 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact988, realises912⟩
-- 00000000001111000000111: sum(unit-interval-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness924 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises924 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7355392 : Nat).testBit i.val) :=
  Core.mk_realises 7355392 (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_true fact999) (dec_true fact1000) (dec_true fact1001) (dec_true fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_true fact1009) (dec_true fact1010) (dec_true fact1011)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow924 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1012, realises924⟩
-- 00001000000111100000111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness941 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1013, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises941 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7370768 : Nat).testBit i.val) :=
  Core.mk_realises 7370768 (dec_false fact1013) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_true fact1027) (dec_true fact1028) (dec_true fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_true fact1035) (dec_true fact1036) (dec_true fact1037)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow941 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370768 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1038, realises941⟩
-- 10001000000111100000111: closed-extension(product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness942 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1039, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises942 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7370769 : Nat).testBit i.val) :=
  Core.mk_realises 7370769 (dec_true fact1039) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_true fact1052) (dec_true fact1053) (dec_true fact1054) (dec_true fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_true fact1061) (dec_true fact1062) (dec_true fact1063)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow942 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370769 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1064, realises942⟩
-- 00001110000111100000111: product(cantor-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness943 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared01.fact576, fact1065, fact1066, fact1067, Shared01.fact566, Shared01.fact579, Shared01.fact575, Shared01.fact543, Shared01.fact574, Shared01.fact546, Shared01.fact556, Shared01.fact564, Shared01.fact560, Shared01.fact572, Shared01.fact562, Shared01.fact558, fact1068, fact1069, fact1070, fact1071, Shared01.fact571, fact1072, Shared01.fact555⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises943 : Core.studyRow ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7370864 : Nat).testBit i.val) :=
  Core.mk_realises 7370864 (dec_false Shared01.fact576) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true Shared01.fact566) (dec_true Shared01.fact579) (dec_true Shared01.fact575) (dec_false Shared01.fact543) (dec_false Shared01.fact574) (dec_false Shared01.fact546) (dec_false Shared01.fact556) (dec_true Shared01.fact564) (dec_true Shared01.fact560) (dec_true Shared01.fact572) (dec_true Shared01.fact562) (dec_false Shared01.fact558) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_true Shared01.fact571) (dec_true fact1072) (dec_true Shared01.fact555)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow943 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared01.fact578, realises943⟩
-- 10001110000111100000111: open-extension(cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness944 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises944 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7370865 : Nat).testBit i.val) :=
  Core.mk_realises 7370865 (dec_true fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_true fact1077) (dec_true fact1078) (dec_true fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_true fact1084) (dec_true fact1085) (dec_true fact1086) (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_true fact1093) (dec_true fact1094) (dec_true fact1095)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow944 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370865 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1096, realises944⟩
-- 11001110000111100000111: cantor-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness945 : (TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (T1Space TopologyByExample.CantorTwoOriginsSpace) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(T2Space TopologyByExample.CantorTwoOriginsSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (CompactSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (PrespectralSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(Finite TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(Countable TopologyByExample.CantorTwoOriginsSpace)) ∧ (FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace) ∧ (SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace) ∧ (BaireSpace TopologyByExample.CantorTwoOriginsSpace) := ⟨Shared03.fact697, Shared03.fact654, Shared03.fact685, Shared03.fact702, Shared02.fact41, Shared02.fact35, Shared02.fact34, Shared03.fact657, Shared03.fact690, Shared03.fact661, Shared03.fact660, Shared03.fact674, Shared03.fact668, Shared03.fact673, Shared03.fact670, Shared03.fact666, Shared03.fact688, Shared03.fact655, Shared03.fact679, Shared03.fact676, Shared03.fact682, Shared03.fact681, Shared02.fact36⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises945 : Core.studyRow (TopologyByExample.CantorTwoOriginsSpace) = (fun i ↦ (7370867 : Nat).testBit i.val) :=
  Core.mk_realises 7370867 (dec_true Shared03.fact697) (dec_true Shared03.fact654) (dec_false Shared03.fact685) (dec_false Shared03.fact702) (dec_true Shared02.fact41) (dec_true Shared02.fact35) (dec_true Shared02.fact34) (dec_false Shared03.fact657) (dec_false Shared03.fact690) (dec_false Shared03.fact661) (dec_false Shared03.fact660) (dec_true Shared03.fact674) (dec_true Shared03.fact668) (dec_true Shared03.fact673) (dec_true Shared03.fact670) (dec_false Shared03.fact666) (dec_false Shared03.fact688) (dec_false Shared03.fact655) (dec_false Shared03.fact679) (dec_false Shared03.fact676) (dec_true Shared03.fact682) (dec_true Shared03.fact681) (dec_true Shared02.fact36)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow945 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370867 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorTwoOriginsSpace), inferInstance, Shared03.fact699, realises945⟩
-- 11111110000111010000111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness984 : (TopologyByExample.TDSpace Circle) ∧ (T1Space Circle) ∧ (TopologyByExample.KCSpace Circle) ∧ (T2Space Circle) ∧ (TopologyByExample.DSpace Circle) ∧ (TopologyByExample.WellFilteredSpace Circle) ∧ (TopologyByExample.SoberSpace Circle) ∧ (¬(AlexandrovDiscrete Circle)) ∧ (¬(TopologyByExample.ScottTopologySpace Circle)) ∧ (¬(TopologyByExample.BSpace Circle)) ∧ (¬(TopologyByExample.CSpace Circle)) ∧ (TopologyByExample.CoreCompactSpace Circle) ∧ (CompactSpace Circle) ∧ (LocallyCompactSpace Circle) ∧ (¬(PrespectralSpace Circle)) ∧ (TopologyByExample.CoherentSpace Circle) ∧ (¬(TopologicalSpace.NoetherianSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(Finite Circle)) ∧ (¬(Countable Circle)) ∧ (FirstCountableTopology Circle) ∧ (SecondCountableTopology Circle) ∧ (BaireSpace Circle) := ⟨Shared03.fact1536, Shared03.fact1531, Shared03.fact1518, Shared03.fact1517, Shared03.fact1532, Shared03.fact1519, Shared03.fact1534, Shared01.fact5, Shared01.fact27, Shared01.fact10, Shared01.fact15, Shared01.fact18, Shared03.fact1510, Shared03.fact1516, Shared01.fact9, fact1097, Shared01.fact26, Shared01.fact8, fact1098, Shared03.fact1529, Shared01.fact22, Shared01.fact25, Shared03.fact1514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises984 : Core.studyRow (Circle) = (fun i ↦ (7387263 : Nat).testBit i.val) :=
  Core.mk_realises 7387263 (dec_true Shared03.fact1536) (dec_true Shared03.fact1531) (dec_true Shared03.fact1518) (dec_true Shared03.fact1517) (dec_true Shared03.fact1532) (dec_true Shared03.fact1519) (dec_true Shared03.fact1534) (dec_false Shared01.fact5) (dec_false Shared01.fact27) (dec_false Shared01.fact10) (dec_false Shared01.fact15) (dec_true Shared01.fact18) (dec_true Shared03.fact1510) (dec_true Shared03.fact1516) (dec_false Shared01.fact9) (dec_true fact1097) (dec_false Shared01.fact26) (dec_false Shared01.fact8) (dec_false fact1098) (dec_false Shared03.fact1529) (dec_true Shared01.fact22) (dec_true Shared01.fact25) (dec_true Shared03.fact1514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow984 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387263 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, Shared03.fact1539, realises984⟩
-- 00000000000101110000111: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness990 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) := ⟨fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises990 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (7399424 : Nat).testBit i.val) :=
  Core.mk_realises 7399424 (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_true fact1110) (dec_false fact1111) (dec_true fact1112) (dec_true fact1113) (dec_true fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_true fact1119) (dec_true fact1120) (dec_true fact1121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow990 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))), inferInstance, fact1122, realises990⟩
-- 10000000000111110000111: sum(cantor-set, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1002 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1002 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7403521 : Nat).testBit i.val) :=
  Core.mk_realises 7403521 (dec_true fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134) (dec_true fact1135) (dec_true fact1136) (dec_true fact1137) (dec_true fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_true fact1143) (dec_true fact1144) (dec_true fact1145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1002 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403521 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1146, realises1002⟩
-- 00001110000111110000111: sum(cantor-set, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1005 : (¬(TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1005 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7403632 : Nat).testBit i.val) :=
  Core.mk_realises 7403632 (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_true fact1151) (dec_true fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_true fact1158) (dec_true fact1159) (dec_true fact1160) (dec_true fact1161) (dec_true fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167) (dec_true fact1168) (dec_true fact1169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1005 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403632 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1170, realises1005⟩
-- 00000000011101100001111: sum(nat-top-scott, sum(khalimsky-line, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1037 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1171, fact1172, fact1173, fact1174, fact1176, fact1178, fact1180, fact1181, fact1183, fact1185, fact1187, fact1189, fact1191, fact1193, fact1195, fact1197, fact1199, fact1200, fact1201, fact1203, fact1205, fact1207, fact1209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1037 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7892480 : Nat).testBit i.val) :=
  Core.mk_realises 7892480 (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1176) (dec_false fact1178) (dec_false fact1180) (dec_false fact1181) (dec_false fact1183) (dec_true fact1185) (dec_true fact1187) (dec_true fact1189) (dec_false fact1191) (dec_true fact1193) (dec_true fact1195) (dec_false fact1197) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_true fact1203) (dec_true fact1205) (dec_true fact1207) (dec_true fact1209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1037 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1211, realises1037⟩
-- 10000001011101100001111: sum(khalimsky-line, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1038 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1212, fact1213, fact1214, fact1215, fact1175, fact1177, fact1179, fact1216, fact1182, fact1184, fact1186, fact1188, fact1190, fact1192, fact1194, fact1196, fact1198, fact1217, fact1218, fact1202, fact1204, fact1206, fact1208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1038 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892609 : Nat).testBit i.val) :=
  Core.mk_realises 7892609 (dec_true fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1175) (dec_false fact1177) (dec_false fact1179) (dec_true fact1216) (dec_false fact1182) (dec_true fact1184) (dec_true fact1186) (dec_true fact1188) (dec_false fact1190) (dec_true fact1192) (dec_true fact1194) (dec_false fact1196) (dec_false fact1198) (dec_false fact1217) (dec_false fact1218) (dec_true fact1202) (dec_true fact1204) (dec_true fact1206) (dec_true fact1208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1038 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1210, realises1038⟩
-- 00000000011111100001111: sum(nat-top-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1052 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1052 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7896576 : Nat).testBit i.val) :=
  Core.mk_realises 7896576 (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228) (dec_true fact1229) (dec_true fact1230) (dec_true fact1231) (dec_true fact1232) (dec_true fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_true fact1238) (dec_true fact1239) (dec_true fact1240) (dec_true fact1241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1052 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1242, realises1052⟩
-- 10000001011111100001111: product(closed-ray-bounded-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1053 : (TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared01.fact631, Shared01.fact634, Shared01.fact620, Shared01.fact636, Shared01.fact614, Shared01.fact637, Shared01.fact627, fact411, Shared02.fact1349, Shared02.fact1314, Shared02.fact1319, Shared02.fact1338, Shared02.fact1328, Shared02.fact1346, Shared02.fact1332, Shared02.fact1324, fact219, Shared01.fact645, fact222, Shared01.fact612, Shared02.fact1344, Shared02.fact1353, Shared01.fact593⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1053 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7896705 : Nat).testBit i.val) :=
  Core.mk_realises 7896705 (dec_true Shared01.fact631) (dec_false Shared01.fact634) (dec_false Shared01.fact620) (dec_false Shared01.fact636) (dec_false Shared01.fact614) (dec_false Shared01.fact637) (dec_false Shared01.fact627) (dec_true fact411) (dec_false Shared02.fact1349) (dec_true Shared02.fact1314) (dec_true Shared02.fact1319) (dec_true Shared02.fact1338) (dec_true Shared02.fact1328) (dec_true Shared02.fact1346) (dec_true Shared02.fact1332) (dec_false Shared02.fact1324) (dec_false fact219) (dec_false Shared01.fact645) (dec_false fact222) (dec_true Shared01.fact612) (dec_true Shared02.fact1344) (dec_true Shared02.fact1353) (dec_true Shared01.fact593)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1053 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896705 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared02.fact1358, realises1053⟩
-- 10000000000111110001111: closed-extension(sum(cofinite-naturals, closed-ray-bounded-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1086 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) := ⟨fact1243, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1086 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) = (fun i ↦ (7927809 : Nat).testBit i.val) :=
  Core.mk_realises 7927809 (dec_true fact1243) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_true fact1256) (dec_true fact1257) (dec_true fact1258) (dec_true fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_true fact1263) (dec_true fact1264) (dec_true fact1265) (dec_true fact1266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1086 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927809 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))), inferInstance, fact1267, realises1086⟩
-- 00000000011111110001111: sum(nat-top-scott, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1093 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1093 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7929344 : Nat).testBit i.val) :=
  Core.mk_realises 7929344 (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_true fact1278) (dec_true fact1279) (dec_true fact1280) (dec_true fact1281) (dec_true fact1282) (dec_true fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_true fact1288) (dec_true fact1289) (dec_true fact1290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1093 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1291, realises1093⟩
-- 10000001011111110001111: closed-ray-bounded-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1094 : (TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := ⟨Shared03.fact241, Shared03.fact242, Shared03.fact238, Shared03.fact243, Shared03.fact233, Shared03.fact237, Shared03.fact240, Shared03.fact215, Shared03.fact239, Shared03.fact216, Shared03.fact218, Shared03.fact229, Shared03.fact220, Shared03.fact228, Shared03.fact221, Shared03.fact219, Shared03.fact224, Shared03.fact244, Shared03.fact235, Shared03.fact232, Shared03.fact236, Shared03.fact231, Shared03.fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1094 : Core.studyRow (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) = (fun i ↦ (7929473 : Nat).testBit i.val) :=
  Core.mk_realises 7929473 (dec_true Shared03.fact241) (dec_false Shared03.fact242) (dec_false Shared03.fact238) (dec_false Shared03.fact243) (dec_false Shared03.fact233) (dec_false Shared03.fact237) (dec_false Shared03.fact240) (dec_true Shared03.fact215) (dec_false Shared03.fact239) (dec_true Shared03.fact216) (dec_true Shared03.fact218) (dec_true Shared03.fact229) (dec_true Shared03.fact220) (dec_true Shared03.fact228) (dec_true Shared03.fact221) (dec_true Shared03.fact219) (dec_false Shared03.fact224) (dec_false Shared03.fact244) (dec_false Shared03.fact235) (dec_true Shared03.fact232) (dec_true Shared03.fact236) (dec_true Shared03.fact231) (dec_true Shared03.fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1094 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929473 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)), inferInstance, Shared03.fact230, realises1094⟩
-- 00000000000111111001111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1099 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1292, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1099 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  Core.mk_realises 7993344 (dec_false fact1292) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_true fact1305) (dec_true fact1306) (dec_true fact1307) (dec_true fact1308) (dec_true fact1309) (dec_false fact1310) (dec_false fact1311) (dec_true fact1312) (dec_true fact1313) (dec_true fact1314) (dec_true fact1315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1099 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1316, realises1099⟩
-- 10000000000111111001111: closed-extension(product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1100 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1317, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1100 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  Core.mk_realises 7993345 (dec_true fact1317) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_true fact1330) (dec_true fact1331) (dec_true fact1332) (dec_true fact1333) (dec_true fact1334) (dec_false fact1335) (dec_false fact1336) (dec_true fact1337) (dec_true fact1338) (dec_true fact1339) (dec_true fact1340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1341, realises1100⟩
-- 00001000000111111001111: closed-extension(product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1101 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1342, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1101 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  Core.mk_realises 7993360 (dec_false fact1342) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_true fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_true fact1354) (dec_true fact1355) (dec_true fact1356) (dec_true fact1357) (dec_true fact1358) (dec_true fact1359) (dec_false fact1360) (dec_false fact1361) (dec_true fact1362) (dec_true fact1363) (dec_true fact1364) (dec_true fact1365)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1366, realises1101⟩
-- 10001000000111111001111: closed-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1102 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) := ⟨fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1102 : Core.studyRow (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)) = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  Core.mk_realises 7993361 (dec_true fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_true fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_true fact1378) (dec_true fact1379) (dec_true fact1380) (dec_true fact1381) (dec_true fact1382) (dec_true fact1383) (dec_false fact1384) (dec_false fact1385) (dec_true fact1386) (dec_true fact1387) (dec_true fact1388) (dec_true fact1389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (CofiniteTopology ℕ)), inferInstance, fact1390, realises1102⟩
-- 11101100000010010000000: sum(van-douwen-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1209 : (TopologyByExample.TDSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))) ∧ (T1Space ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))) ∧ (¬(T2Space ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (CompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(Countable ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(BaireSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) := ⟨fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1209 : Core.studyRow ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)) = (fun i ↦ (36919 : Nat).testBit i.val) :=
  Core.mk_realises 36919 (dec_true fact1391) (dec_true fact1392) (dec_true fact1393) (dec_false fact1394) (dec_true fact1395) (dec_true fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_true fact1403) (dec_false fact1404) (dec_false fact1405) (dec_true fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36919 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)), inferInstance, fact1414, realises1209⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
