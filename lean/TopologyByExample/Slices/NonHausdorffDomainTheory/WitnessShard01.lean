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
private noncomputable abbrev sp39 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp40 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp41 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp42 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp43 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp44 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp45 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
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
  propLogic34 _ _ _ Shared03.fact218 («conditional_rule.sum-t1» (X := (sp68)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic34 _ _ _ Shared03.fact214 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact2 : ¬(T2Space (sp15)) :=
  propLogic34 _ _ _ Shared03.fact219 («conditional_rule.sum-t2» (X := (sp68)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact3 : PrespectralSpace (sp15) :=
  propLogic31 _ _ _ Shared03.fact197 Shared03.fact514 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact4 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic34 _ _ _ Shared03.fact220 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact5 : ¬(BaireSpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact504 («conditional_rule.sum-baire» (X := (sp68)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact6 : TopologyByExample.TDSpace (sp43) :=
  propLogic56 _ _ _ Shared03.fact217 Shared03.fact494 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact7 : ¬(T1Space (sp43)) :=
  propLogic27 _ _ _ Shared03.fact218 («conditional_rule.sum-t1» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact8 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic38 _ _ _ Shared03.fact786 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact9 : ¬(T2Space (sp43)) :=
  propLogic38 _ _ _ Shared03.fact805 («conditional_rule.sum-t2» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact10 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic27 _ _ _ Shared03.fact209 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact11 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic38 _ _ _ Shared03.fact172 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact12 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic38 _ _ _ Shared03.fact173 («conditional_rule.sum-sober» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact13 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic38 _ _ _ Shared03.fact91 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact14 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic38 _ _ _ Shared03.fact164 («conditional_rule.sum-scott» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact15 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic38 _ _ _ Shared03.fact98 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic38 _ _ _ Shared03.fact97 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact17 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic56 _ _ _ Shared03.fact205 Shared03.fact128 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact18 : CompactSpace (sp43) :=
  propLogic56 _ _ _ Shared03.fact196 Shared03.fact509 («conditional_rule.sum-compact» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact19 : LocallyCompactSpace (sp43) :=
  propLogic56 _ _ _ Shared03.fact204 Shared03.fact127 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact20 : PrespectralSpace (sp43) :=
  propLogic56 _ _ _ Shared03.fact197 Shared03.fact126 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact21 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic56 _ _ _ Shared03.fact195 Shared03.fact480 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact22 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic27 _ _ _ Shared03.fact200 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact23 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic38 _ _ _ Shared03.fact809 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact24 : ¬(Finite (sp43)) :=
  propLogic38 _ _ _ Shared03.fact150 («conditional_rule.sum-finite» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact25 : Countable (sp43) :=
  propLogic56 _ _ _ Shared03.fact208 Shared03.fact484 («conditional_rule.sum-countable» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact26 : ¬(FirstCountableTopology (sp43)) :=
  propLogic38 _ _ _ Shared03.fact90 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact27 : ¬(SecondCountableTopology (sp43)) :=
  propLogic38 _ _ _ Shared03.fact168 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact28 : ¬(BaireSpace (sp43)) :=
  propLogic38 _ _ _ Shared03.fact476 («conditional_rule.sum-baire» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact29 : T0Space (sp43) :=
  propLogic56 _ _ _ Shared03.fact206 Shared03.fact181 («conditional_rule.sum-t0» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact30 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic39 _ _ _ Shared03.fact1152 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact31 : ¬(T1Space (sp13)) :=
  propLogic40 _ _ _ Shared02.fact787 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic40 _ _ _ Shared02.fact778 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact33 : ¬(T2Space (sp13)) :=
  propLogic40 _ _ _ Shared02.fact788 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact34 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic40 _ _ _ Shared02.fact775 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact35 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic40 _ _ _ Shared02.fact789 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact36 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic40 _ _ _ Shared02.fact784 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact37 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic39 _ _ _ Shared00.fact1056 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact38 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic40 _ _ _ Shared02.fact782 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact39 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic39 _ _ _ Shared00.fact1058 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact40 : TopologyByExample.CSpace (sp13) :=
  propLogic42 _ _ _ Shared03.fact1139 Shared02.fact769 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact41 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic42 _ _ _ Shared03.fact1141 Shared02.fact773 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact42 : ¬(CompactSpace (sp13)) :=
  propLogic39 _ _ _ Shared00.fact1061 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact43 : LocallyCompactSpace (sp13) :=
  propLogic42 _ _ _ Shared03.fact1140 Shared02.fact779 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact44 : ¬(PrespectralSpace (sp13)) :=
  propLogic39 _ _ _ Shared00.fact1057 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact45 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic40 _ _ _ Shared02.fact770 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact46 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic40 _ _ _ Shared02.fact781 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic40 _ _ _ Shared02.fact790 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact48 : ¬(Finite (sp13)) :=
  propLogic40 _ _ _ Shared02.fact776 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact49 : ¬(Countable (sp13)) :=
  propLogic40 _ _ _ Shared02.fact774 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact50 : FirstCountableTopology (sp13) :=
  propLogic42 _ _ _ Shared03.fact980 Shared02.fact777 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact51 : ¬(SecondCountableTopology (sp13)) :=
  propLogic40 _ _ _ Shared02.fact783 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact52 : ¬(BaireSpace (sp13)) :=
  propLogic39 _ _ _ Shared03.fact1133 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact53 : T0Space (sp13) :=
  propLogic42 _ _ _ Shared03.fact992 Shared02.fact786 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp37)))
private theorem fact54 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic30 _ _ fact30 («conditional_rule.open-extension-t-d» (X := (sp13)))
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
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (sp13)))
private theorem fact58 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h118 : Nonempty (sp13) := condition56
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (sp13)))
private theorem fact59 : ¬(T2Space (sp2)) :=
  have _h121 : Nonempty (sp13) := condition56
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (sp13)))
private theorem fact60 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic30 _ _ fact34 («conditional_rule.open-extension-d-space» (X := (sp13)))
private theorem fact61 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic30 _ _ fact35 («conditional_rule.open-extension-well-filtered» (X := (sp13)))
private theorem fact62 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic30 _ _ fact36 («conditional_rule.open-extension-sober» (X := (sp13)))
private theorem fact63 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic30 _ _ fact37 («conditional_rule.open-extension-alexandrov» (X := (sp13)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic30 _ _ fact38 («conditional_rule.open-extension-scott» (X := (sp13)))
private theorem fact65 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic30 _ _ fact39 («conditional_rule.open-extension-b-space» (X := (sp13)))
private theorem fact66 : TopologyByExample.CSpace (sp2) :=
  propLogic32 _ _ fact40 («conditional_rule.open-extension-c-space» (X := (sp13)))
private theorem fact67 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic32 _ _ fact41 («conditional_rule.open-extension-core-compact» (X := (sp13)))
private theorem fact68 : CompactSpace (sp2) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp13)))
private theorem fact69 : LocallyCompactSpace (sp2) :=
  propLogic32 _ _ fact43 («conditional_rule.open-extension-locally-compact» (X := (sp13)))
private theorem fact70 : ¬(PrespectralSpace (sp2)) :=
  propLogic30 _ _ fact44 («conditional_rule.open-extension-compact-open-basis» (X := (sp13)))
private theorem fact71 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic30 _ _ fact45 («conditional_rule.open-extension-coherent» (X := (sp13)))
private theorem fact72 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic30 _ _ fact46 («conditional_rule.open-extension-noetherian» (X := (sp13)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h150 : Nonempty (sp13) := condition56
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp13)))
private theorem fact74 : ¬(Finite (sp2)) :=
  propLogic30 _ _ fact48 («conditional_rule.open-extension-finite» (X := (sp13)))
private theorem fact75 : ¬(Countable (sp2)) :=
  propLogic30 _ _ fact49 («conditional_rule.open-extension-countable» (X := (sp13)))
private theorem fact76 : FirstCountableTopology (sp2) :=
  propLogic32 _ _ fact50 («conditional_rule.open-extension-first-countable» (X := (sp13)))
private theorem fact77 : ¬(SecondCountableTopology (sp2)) :=
  propLogic30 _ _ fact51 («conditional_rule.open-extension-second-countable» (X := (sp13)))
private theorem fact78 : ¬(BaireSpace (sp2)) :=
  propLogic30 _ _ fact52 («conditional_rule.open-extension-baire» (X := (sp13)))
private theorem fact79 : T0Space (sp2) :=
  propLogic32 _ _ fact53 («conditional_rule.open-extension-t0» (X := (sp13)))
private theorem fact80 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic34 _ _ _ Shared03.fact1231 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact81 : ¬(T1Space (sp7)) :=
  propLogic28 _ _ _ Shared01.fact709 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact82 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic28 _ _ _ Shared01.fact697 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact83 : ¬(T2Space (sp7)) :=
  propLogic28 _ _ _ Shared01.fact711 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact84 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic28 _ _ _ Shared01.fact687 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact85 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic28 _ _ _ Shared01.fact712 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact86 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic28 _ _ _ Shared01.fact703 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact87 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic34 _ _ _ Shared03.fact1200 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact88 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic28 _ _ _ Shared01.fact699 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact89 : TopologyByExample.BSpace (sp7) :=
  propLogic31 _ _ _ Shared03.fact1203 Shared01.fact664 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact90 : TopologyByExample.CSpace (sp7) :=
  propLogic31 _ _ _ Shared03.fact1207 Shared01.fact670 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact91 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic31 _ _ _ Shared03.fact1215 Shared01.fact682 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact92 : CompactSpace (sp7) :=
  propLogic31 _ _ _ Shared03.fact1211 Shared01.fact676 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact93 : LocallyCompactSpace (sp7) :=
  propLogic31 _ _ _ Shared03.fact1223 Shared01.fact698 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact94 : PrespectralSpace (sp7) :=
  propLogic31 _ _ _ Shared03.fact1213 Shared01.fact679 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact95 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic34 _ _ _ Shared03.fact1209 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact96 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic34 _ _ _ Shared03.fact1374 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact97 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic28 _ _ _ Shared01.fact719 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact98 : ¬(Finite (sp7)) :=
  propLogic28 _ _ _ Shared01.fact690 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact99 : ¬(Countable (sp7)) :=
  propLogic28 _ _ _ Shared01.fact685 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact100 : FirstCountableTopology (sp7) :=
  propLogic31 _ _ _ Shared03.fact1220 Shared01.fact693 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact101 : ¬(SecondCountableTopology (sp7)) :=
  propLogic28 _ _ _ Shared01.fact701 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact102 : ¬(BaireSpace (sp7)) :=
  propLogic28 _ _ _ Shared01.fact667 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact103 : T0Space (sp7) :=
  propLogic31 _ _ _ Shared03.fact1233 Shared01.fact707 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp47)))
private theorem fact104 : TopologyByExample.TDSpace (sp23) :=
  propLogic42 _ _ _ Shared03.fact796 Shared01.fact706 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact105 : ¬(T1Space (sp23)) :=
  propLogic39 _ _ _ Shared03.fact802 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact106 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic39 _ _ _ Shared02.fact623 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact107 : ¬(T2Space (sp23)) :=
  propLogic39 _ _ _ Shared02.fact632 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact108 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic40 _ _ _ Shared01.fact687 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact109 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic40 _ _ _ Shared01.fact712 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact110 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic40 _ _ _ Shared01.fact703 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact111 : AlexandrovDiscrete (sp23) :=
  propLogic42 _ _ _ Shared03.fact773 Shared01.fact661 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact112 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic40 _ _ _ Shared01.fact699 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact113 : TopologyByExample.BSpace (sp23) :=
  propLogic42 _ _ _ Shared03.fact774 Shared01.fact664 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact114 : TopologyByExample.CSpace (sp23) :=
  propLogic42 _ _ _ Shared03.fact827 Shared01.fact670 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact115 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic42 _ _ _ Shared03.fact778 Shared01.fact682 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact116 : CompactSpace (sp23) :=
  propLogic42 _ _ _ Shared03.fact830 Shared01.fact676 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact117 : LocallyCompactSpace (sp23) :=
  propLogic42 _ _ _ Shared03.fact777 Shared01.fact698 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact118 : PrespectralSpace (sp23) :=
  propLogic42 _ _ _ Shared03.fact775 Shared01.fact679 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact119 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic39 _ _ _ Shared03.fact771 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact120 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic39 _ _ _ Shared03.fact789 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact121 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic39 _ _ _ Shared02.fact634 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact122 : ¬(Finite (sp23)) :=
  propLogic39 _ _ _ Shared02.fact621 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact123 : ¬(Countable (sp23)) :=
  propLogic40 _ _ _ Shared01.fact685 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact124 : FirstCountableTopology (sp23) :=
  propLogic42 _ _ _ Shared03.fact837 Shared01.fact693 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact125 : ¬(SecondCountableTopology (sp23)) :=
  propLogic40 _ _ _ Shared01.fact701 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact126 : ¬(BaireSpace (sp23)) :=
  propLogic40 _ _ _ Shared01.fact667 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact127 : T0Space (sp23) :=
  propLogic42 _ _ _ Shared03.fact795 Shared01.fact707 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact128 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic34 _ _ _ Shared03.fact1152 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact129 : ¬(T1Space (sp46)) :=
  propLogic28 _ _ _ Shared03.fact587 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact130 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic28 _ _ _ Shared03.fact614 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact131 : ¬(T2Space (sp46)) :=
  propLogic28 _ _ _ Shared03.fact623 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact132 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic28 _ _ _ Shared03.fact560 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact133 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic28 _ _ _ Shared03.fact579 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact134 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic28 _ _ _ Shared03.fact580 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact135 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic34 _ _ _ Shared00.fact1056 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact136 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic28 _ _ _ Shared03.fact610 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact137 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic34 _ _ _ Shared00.fact1058 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact138 : TopologyByExample.CSpace (sp46) :=
  propLogic31 _ _ _ Shared03.fact1139 Shared02.fact192 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact139 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic31 _ _ _ Shared03.fact1141 Shared03.fact555 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact140 : ¬(CompactSpace (sp46)) :=
  propLogic34 _ _ _ Shared00.fact1061 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact141 : LocallyCompactSpace (sp46) :=
  propLogic31 _ _ _ Shared03.fact1140 Shared03.fact554 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact142 : ¬(PrespectralSpace (sp46)) :=
  propLogic34 _ _ _ Shared00.fact1057 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact143 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic31 _ _ _ Shared03.fact971 Shared02.fact194 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact144 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic34 _ _ _ Shared00.fact1066 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact145 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic28 _ _ _ Shared03.fact631 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact146 : ¬(Finite (sp46)) :=
  propLogic28 _ _ _ Shared03.fact611 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact147 : ¬(Countable (sp46)) :=
  propLogic28 _ _ _ Shared03.fact607 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact148 : FirstCountableTopology (sp46) :=
  propLogic31 _ _ _ Shared03.fact980 Shared03.fact564 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact149 : ¬(SecondCountableTopology (sp46)) :=
  propLogic28 _ _ _ Shared03.fact576 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact150 : ¬(BaireSpace (sp46)) :=
  propLogic34 _ _ _ Shared03.fact1133 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact151 : T0Space (sp46) :=
  propLogic31 _ _ _ Shared03.fact992 Shared03.fact578 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp66)))
private theorem fact152 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic30 _ _ fact128 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition153 : Nonempty (sp46) := by
  have h312 : Nonempty TopologyByExample.RealScottSpace := condition55
  let : Nonempty TopologyByExample.RealScottSpace := h312
  have h311 : Nonempty (sp46) := inferInstance
  exact h311
private theorem fact154 : ¬(T1Space (sp25)) :=
  have _h313 : Nonempty (sp46) := condition153
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact155 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h316 : Nonempty (sp46) := condition153
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact156 : ¬(T2Space (sp25)) :=
  have _h319 : Nonempty (sp46) := condition153
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact157 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic30 _ _ fact132 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact158 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic30 _ _ fact133 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact159 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic30 _ _ fact134 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact160 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic30 _ _ fact135 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact161 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic30 _ _ fact136 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact162 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic30 _ _ fact137 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact163 : TopologyByExample.CSpace (sp25) :=
  propLogic32 _ _ fact138 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact164 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic32 _ _ fact139 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact165 : CompactSpace (sp25) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact166 : LocallyCompactSpace (sp25) :=
  propLogic32 _ _ fact141 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact167 : ¬(PrespectralSpace (sp25)) :=
  propLogic30 _ _ fact142 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact168 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic32 _ _ fact143 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact169 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic30 _ _ fact144 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact170 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h348 : Nonempty (sp46) := condition153
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact171 : ¬(Finite (sp25)) :=
  propLogic30 _ _ fact146 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact172 : ¬(Countable (sp25)) :=
  propLogic30 _ _ fact147 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact173 : FirstCountableTopology (sp25) :=
  propLogic32 _ _ fact148 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact174 : ¬(SecondCountableTopology (sp25)) :=
  propLogic30 _ _ fact149 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact175 : ¬(BaireSpace (sp25)) :=
  propLogic30 _ _ fact150 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact176 : T0Space (sp25) :=
  propLogic32 _ _ fact151 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact177 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic39 _ _ _ Shared03.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact178 : ¬(T1Space (sp22)) :=
  propLogic39 _ _ _ Shared02.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact179 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic39 _ _ _ Shared02.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact180 : ¬(T2Space (sp22)) :=
  propLogic39 _ _ _ Shared02.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact181 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic40 _ _ _ Shared01.fact687 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact182 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic40 _ _ _ Shared01.fact712 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact183 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic40 _ _ _ Shared01.fact703 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact184 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic39 _ _ _ Shared03.fact1199 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact185 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic40 _ _ _ Shared01.fact699 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact186 : TopologyByExample.BSpace (sp22) :=
  propLogic42 _ _ _ Shared03.fact512 Shared01.fact664 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact187 : TopologyByExample.CSpace (sp22) :=
  propLogic42 _ _ _ Shared03.fact515 Shared01.fact670 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact188 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic42 _ _ _ Shared03.fact517 Shared01.fact682 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact189 : CompactSpace (sp22) :=
  propLogic42 _ _ _ Shared03.fact510 Shared01.fact676 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact190 : LocallyCompactSpace (sp22) :=
  propLogic42 _ _ _ Shared03.fact516 Shared01.fact698 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact191 : PrespectralSpace (sp22) :=
  propLogic42 _ _ _ Shared03.fact513 Shared01.fact679 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact192 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic42 _ _ _ Shared02.fact362 Shared01.fact673 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact193 : TopologicalSpace.NoetherianSpace (sp22) :=
  propLogic42 _ _ _ Shared03.fact506 Shared01.fact672 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact194 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic39 _ _ _ Shared02.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact195 : ¬(Finite (sp22)) :=
  propLogic39 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact196 : ¬(Countable (sp22)) :=
  propLogic40 _ _ _ Shared01.fact685 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact197 : FirstCountableTopology (sp22) :=
  propLogic42 _ _ _ Shared03.fact1057 Shared01.fact693 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact198 : ¬(SecondCountableTopology (sp22)) :=
  propLogic40 _ _ _ Shared01.fact701 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact199 : ¬(BaireSpace (sp22)) :=
  propLogic40 _ _ _ Shared01.fact667 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact200 : T0Space (sp22) :=
  propLogic42 _ _ _ Shared03.fact526 Shared01.fact707 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact201 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic39 _ _ _ Shared03.fact1152 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact202 : ¬(T1Space (sp18)) :=
  propLogic40 _ _ _ Shared02.fact753 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact203 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic40 _ _ _ Shared02.fact739 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact204 : ¬(T2Space (sp18)) :=
  propLogic40 _ _ _ Shared02.fact755 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact205 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic40 _ _ _ Shared02.fact733 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact206 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic40 _ _ _ Shared02.fact756 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact207 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic40 _ _ _ Shared02.fact746 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact208 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic39 _ _ _ Shared00.fact1056 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact209 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic40 _ _ _ Shared02.fact742 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact210 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic39 _ _ _ Shared00.fact1058 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact211 : TopologyByExample.CSpace (sp18) :=
  propLogic42 _ _ _ Shared03.fact1139 Shared02.fact714 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact212 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic42 _ _ _ Shared03.fact1141 Shared02.fact726 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact213 : ¬(CompactSpace (sp18)) :=
  propLogic39 _ _ _ Shared00.fact1061 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact214 : LocallyCompactSpace (sp18) :=
  propLogic42 _ _ _ Shared03.fact1140 Shared02.fact740 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact215 : ¬(PrespectralSpace (sp18)) :=
  propLogic39 _ _ _ Shared00.fact1057 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact216 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic40 _ _ _ Shared02.fact716 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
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
private theorem fact219 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have _h447 : Nonempty (sp68) := condition217
  have _h449 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition218
  propLogic27 _ _ _ Shared03.fact200 («conditional_rule.product-noetherian» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact220 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic40 _ _ _ fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact221 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic40 _ _ _ Shared02.fact764 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact222 : ¬(Finite (sp44)) :=
  have _h456 : Nonempty (sp68) := condition217
  have _h457 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition218
  propLogic27 _ _ _ Shared03.fact211 («conditional_rule.product-finite» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact223 : ¬(Finite (sp18)) :=
  propLogic40 _ _ _ fact222 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact224 : ¬(Countable (sp18)) :=
  propLogic39 _ _ _ Shared00.fact1055 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact225 : FirstCountableTopology (sp18) :=
  propLogic42 _ _ _ Shared03.fact980 Shared02.fact736 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact226 : SecondCountableTopology (sp18) :=
  propLogic42 _ _ _ Shared03.fact979 Shared02.fact744 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact227 : ¬(BaireSpace (sp18)) :=
  propLogic39 _ _ _ Shared03.fact1133 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact228 : T0Space (sp18) :=
  propLogic42 _ _ _ Shared03.fact992 Shared02.fact751 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp44)))
private theorem fact229 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic30 _ _ fact201 («conditional_rule.open-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition230 : Nonempty (sp18) := by
  have h474 : Nonempty TopologyByExample.RealScottSpace := condition55
  let : Nonempty TopologyByExample.RealScottSpace := h474
  have h473 : Nonempty (sp18) := inferInstance
  exact h473
private theorem fact231 : ¬(T1Space (sp8)) :=
  have _h475 : Nonempty (sp18) := condition230
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (sp18)))
private theorem fact232 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h478 : Nonempty (sp18) := condition230
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (sp18)))
private theorem fact233 : ¬(T2Space (sp8)) :=
  have _h481 : Nonempty (sp18) := condition230
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (sp18)))
private theorem fact234 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic30 _ _ fact205 («conditional_rule.open-extension-d-space» (X := (sp18)))
private theorem fact235 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic30 _ _ fact206 («conditional_rule.open-extension-well-filtered» (X := (sp18)))
private theorem fact236 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic30 _ _ fact207 («conditional_rule.open-extension-sober» (X := (sp18)))
private theorem fact237 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic30 _ _ fact208 («conditional_rule.open-extension-alexandrov» (X := (sp18)))
private theorem fact238 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic30 _ _ fact209 («conditional_rule.open-extension-scott» (X := (sp18)))
private theorem fact239 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic30 _ _ fact210 («conditional_rule.open-extension-b-space» (X := (sp18)))
private theorem fact240 : TopologyByExample.CSpace (sp8) :=
  propLogic32 _ _ fact211 («conditional_rule.open-extension-c-space» (X := (sp18)))
private theorem fact241 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic32 _ _ fact212 («conditional_rule.open-extension-core-compact» (X := (sp18)))
private theorem fact242 : CompactSpace (sp8) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp18)))
private theorem fact243 : LocallyCompactSpace (sp8) :=
  propLogic32 _ _ fact214 («conditional_rule.open-extension-locally-compact» (X := (sp18)))
private theorem fact244 : ¬(PrespectralSpace (sp8)) :=
  propLogic30 _ _ fact215 («conditional_rule.open-extension-compact-open-basis» (X := (sp18)))
private theorem fact245 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic30 _ _ fact216 («conditional_rule.open-extension-coherent» (X := (sp18)))
private theorem fact246 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic30 _ _ fact220 («conditional_rule.open-extension-noetherian» (X := (sp18)))
private theorem fact247 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h510 : Nonempty (sp18) := condition230
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact248 : ¬(Finite (sp8)) :=
  propLogic30 _ _ fact223 («conditional_rule.open-extension-finite» (X := (sp18)))
private theorem fact249 : ¬(Countable (sp8)) :=
  propLogic30 _ _ fact224 («conditional_rule.open-extension-countable» (X := (sp18)))
private theorem fact250 : FirstCountableTopology (sp8) :=
  propLogic32 _ _ fact225 («conditional_rule.open-extension-first-countable» (X := (sp18)))
private theorem fact251 : SecondCountableTopology (sp8) :=
  propLogic32 _ _ fact226 («conditional_rule.open-extension-second-countable» (X := (sp18)))
private theorem fact252 : ¬(BaireSpace (sp8)) :=
  propLogic30 _ _ fact227 («conditional_rule.open-extension-baire» (X := (sp18)))
private theorem fact253 : T0Space (sp8) :=
  propLogic32 _ _ fact228 («conditional_rule.open-extension-t0» (X := (sp18)))
private theorem fact254 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic39 _ _ _ Shared03.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact255 : ¬(T1Space (sp27)) :=
  propLogic39 _ _ _ Shared02.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact256 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic39 _ _ _ Shared02.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact257 : ¬(T2Space (sp27)) :=
  propLogic39 _ _ _ Shared02.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact258 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic40 _ _ _ Shared02.fact678 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact259 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic40 _ _ _ Shared02.fact697 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact260 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic40 _ _ _ Shared02.fact690 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact261 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic39 _ _ _ Shared03.fact1199 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact262 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic40 _ _ _ Shared02.fact685 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact263 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic40 _ _ _ Shared02.fact668 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact264 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic40 _ _ _ Shared02.fact671 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact265 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic42 _ _ _ Shared03.fact517 Shared02.fact676 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact266 : CompactSpace (sp27) :=
  propLogic42 _ _ _ Shared03.fact510 Shared02.fact673 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact267 : LocallyCompactSpace (sp27) :=
  propLogic42 _ _ _ Shared03.fact516 Shared02.fact683 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact268 : PrespectralSpace (sp27) :=
  propLogic42 _ _ _ Shared03.fact513 Shared02.fact675 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact269 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic40 _ _ _ Shared02.fact672 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact270 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic40 _ _ _ Shared02.fact684 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact271 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic39 _ _ _ Shared02.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact272 : ¬(Finite (sp27)) :=
  propLogic39 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact273 : ¬(Countable (sp27)) :=
  propLogic40 _ _ _ Shared02.fact677 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact274 : FirstCountableTopology (sp27) :=
  propLogic42 _ _ _ Shared03.fact1057 Shared02.fact681 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact275 : SecondCountableTopology (sp27) :=
  propLogic42 _ _ _ Shared03.fact1056 Shared02.fact687 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact276 : ¬(BaireSpace (sp27)) :=
  propLogic40 _ _ _ Shared02.fact670 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact277 : T0Space (sp27) :=
  propLogic42 _ _ _ Shared03.fact526 Shared02.fact693 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact278 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic39 _ _ _ Shared03.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact279 : ¬(T1Space (sp33)) :=
  propLogic39 _ _ _ Shared02.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact280 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic39 _ _ _ Shared02.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact281 : ¬(T2Space (sp33)) :=
  propLogic39 _ _ _ Shared02.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact282 : TopologyByExample.DSpace (sp33) :=
  propLogic42 _ _ _ Shared03.fact1047 Shared01.fact563 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact283 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact596 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact284 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact586 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact285 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic39 _ _ _ Shared03.fact1199 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact286 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact580 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact287 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact546 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact288 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact555 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact289 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic42 _ _ _ Shared03.fact517 Shared00.fact818 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact290 : CompactSpace (sp33) :=
  propLogic42 _ _ _ Shared03.fact510 Shared00.fact813 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact291 : LocallyCompactSpace (sp33) :=
  propLogic42 _ _ _ Shared03.fact516 Shared00.fact830 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact292 : PrespectralSpace (sp33) :=
  propLogic42 _ _ _ Shared03.fact513 Shared00.fact815 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact293 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact557 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact294 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact577 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact295 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic39 _ _ _ Shared02.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact296 : ¬(Finite (sp33)) :=
  propLogic39 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact297 : ¬(Countable (sp33)) :=
  propLogic40 _ _ _ Shared01.fact560 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact298 : FirstCountableTopology (sp33) :=
  propLogic42 _ _ _ Shared03.fact1057 Shared01.fact572 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact299 : SecondCountableTopology (sp33) :=
  propLogic42 _ _ _ Shared03.fact1056 Shared01.fact582 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact300 : ¬(BaireSpace (sp33)) :=
  propLogic40 _ _ _ Shared01.fact553 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact301 : T0Space (sp33) :=
  propLogic42 _ _ _ Shared03.fact526 Shared01.fact592 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact302 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic32 _ _ Shared00.fact818 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact303 : CompactSpace (sp38) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact304 : LocallyCompactSpace (sp38) :=
  propLogic32 _ _ Shared00.fact830 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact305 : PrespectralSpace (sp38) :=
  propLogic32 _ _ Shared00.fact815 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact306 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic34 _ _ _ Shared03.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact307 : ¬(T1Space (sp40)) :=
  propLogic34 _ _ _ Shared02.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact308 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic34 _ _ _ Shared02.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact309 : ¬(T2Space (sp40)) :=
  propLogic34 _ _ _ Shared02.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact310 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic34 _ _ _ Shared03.fact740 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact311 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic28 _ _ _ fact310 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact312 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic34 _ _ _ Shared03.fact753 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact313 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic28 _ _ _ fact312 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact314 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic34 _ _ _ Shared03.fact754 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact315 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic28 _ _ _ fact314 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact316 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic34 _ _ _ Shared03.fact1199 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact317 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact1191 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact318 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic28 _ _ _ fact317 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact319 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact1158 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact320 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic28 _ _ _ fact319 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact321 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact1164 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact322 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic28 _ _ _ fact321 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact323 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic31 _ _ _ Shared03.fact736 Shared03.fact1178 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact324 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic31 _ _ _ Shared03.fact517 fact323 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact325 : ¬(CompactSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact1172 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact326 : ¬(CompactSpace (sp40)) :=
  propLogic28 _ _ _ fact325 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact327 : LocallyCompactSpace (sp62) :=
  propLogic31 _ _ _ Shared03.fact735 Shared03.fact1187 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact328 : LocallyCompactSpace (sp40) :=
  propLogic31 _ _ _ Shared03.fact516 fact327 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact329 : PrespectralSpace (sp62) :=
  propLogic31 _ _ _ Shared03.fact732 Shared03.fact1176 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact330 : PrespectralSpace (sp40) :=
  propLogic31 _ _ _ Shared03.fact513 fact329 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact331 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic31 _ _ _ Shared02.fact1196 Shared03.fact1168 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact332 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic31 _ _ _ Shared02.fact362 fact331 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact333 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact1189 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact334 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic28 _ _ _ fact333 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact335 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic34 _ _ _ Shared02.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact336 : ¬(Finite (sp40)) :=
  propLogic34 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact337 : ¬(Countable (sp62)) :=
  propLogic28 _ _ _ Shared03.fact1180 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact338 : ¬(Countable (sp40)) :=
  propLogic28 _ _ _ fact337 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact339 : FirstCountableTopology (sp62) :=
  propLogic31 _ _ _ Shared03.fact877 Shared03.fact1185 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact340 : FirstCountableTopology (sp40) :=
  propLogic31 _ _ _ Shared03.fact1057 fact339 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact341 : SecondCountableTopology (sp62) :=
  propLogic31 _ _ _ Shared03.fact885 Shared03.fact1193 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact342 : SecondCountableTopology (sp40) :=
  propLogic31 _ _ _ Shared03.fact1056 fact341 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact343 : ¬(BaireSpace (sp62)) :=
  propLogic34 _ _ _ Shared03.fact724 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact344 : ¬(BaireSpace (sp40)) :=
  propLogic28 _ _ _ fact343 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact345 : T0Space (sp62) :=
  propLogic31 _ _ _ Shared03.fact752 Shared03.fact1196 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact346 : T0Space (sp40) :=
  propLogic31 _ _ _ Shared03.fact526 fact345 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp62)))
private theorem fact347 : TopologyByExample.TDSpace (sp62) :=
  propLogic31 _ _ _ Shared03.fact888 Shared01.fact918 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact348 : ¬(T1Space (sp62)) :=
  propLogic34 _ _ _ Shared03.fact758 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact349 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic34 _ _ _ Shared03.fact745 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact350 : ¬(T2Space (sp62)) :=
  propLogic34 _ _ _ Shared03.fact760 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact351 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic28 _ _ _ Shared01.fact870 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact352 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic34 _ _ _ Shared03.fact764 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact353 : ¬(Finite (sp62)) :=
  propLogic34 _ _ _ Shared03.fact742 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact354 : TopologyByExample.TDSpace (sp67) :=
  propLogic31 _ _ _ Shared03.fact10 Shared03.fact888 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact355 : ¬(T1Space (sp67)) :=
  propLogic28 _ _ _ Shared03.fact758 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact356 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic28 _ _ _ Shared03.fact745 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact357 : ¬(T2Space (sp67)) :=
  propLogic28 _ _ _ Shared03.fact760 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact358 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic28 _ _ _ Shared03.fact740 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact359 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic28 _ _ _ Shared03.fact753 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact360 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic28 _ _ _ Shared03.fact754 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact361 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic34 _ _ _ Shared03.fact5 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact362 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic34 _ _ _ Shared03.fact42 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact363 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic34 _ _ _ Shared03.fact12 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact364 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic34 _ _ _ Shared03.fact11 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact365 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic31 _ _ _ Shared03.fact29 Shared03.fact736 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact366 : CompactSpace (sp67) :=
  propLogic31 _ _ _ Shared03.fact21 Shared03.fact730 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact367 : LocallyCompactSpace (sp67) :=
  propLogic31 _ _ _ Shared03.fact27 Shared03.fact735 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact368 : PrespectralSpace (sp67) :=
  propLogic31 _ _ _ Shared03.fact28 Shared03.fact732 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact369 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic31 _ _ _ Shared03.fact18 Shared02.fact1196 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact370 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic34 _ _ _ Shared03.fact41 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact371 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic28 _ _ _ Shared03.fact764 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact372 : ¬(Finite (sp67)) :=
  propLogic34 _ _ _ Shared03.fact32 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact373 : ¬(Countable (sp67)) :=
  propLogic34 _ _ _ Shared03.fact30 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact374 : FirstCountableTopology (sp67) :=
  propLogic31 _ _ _ Shared03.fact36 Shared03.fact877 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact375 : SecondCountableTopology (sp67) :=
  propLogic31 _ _ _ Shared03.fact40 Shared03.fact885 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact376 : ¬(BaireSpace (sp67)) :=
  propLogic28 _ _ _ Shared03.fact724 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact377 : T0Space (sp67) :=
  propLogic31 _ _ _ Shared03.fact39 Shared03.fact752 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact378 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic27 _ _ _ Shared02.fact1185 («conditional_rule.sum-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact379 : ¬(T1Space (sp0)) :=
  propLogic27 _ _ _ Shared02.fact1187 («conditional_rule.sum-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact380 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic27 _ _ _ Shared02.fact1181 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact381 : ¬(T2Space (sp0)) :=
  propLogic27 _ _ _ Shared02.fact1188 («conditional_rule.sum-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact382 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic38 _ _ _ Shared02.fact1223 («conditional_rule.sum-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact383 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic38 _ _ _ Shared02.fact1230 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact384 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic38 _ _ _ Shared02.fact1228 («conditional_rule.sum-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact385 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic27 _ _ _ Shared02.fact1170 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact386 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic38 _ _ _ Shared02.fact1226 («conditional_rule.sum-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact387 : TopologyByExample.BSpace (sp0) :=
  propLogic56 _ _ _ Shared02.fact1171 Shared02.fact1216 («conditional_rule.sum-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact388 : TopologyByExample.CSpace (sp0) :=
  propLogic56 _ _ _ Shared02.fact1172 Shared02.fact1218 («conditional_rule.sum-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact389 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic56 _ _ _ Shared02.fact1177 Shared02.fact1222 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact390 : ¬(CompactSpace (sp0)) :=
  propLogic27 _ _ _ Shared02.fact1175 («conditional_rule.sum-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact391 : LocallyCompactSpace (sp0) :=
  propLogic56 _ _ _ Shared02.fact1182 Shared02.fact1225 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact392 : PrespectralSpace (sp0) :=
  propLogic56 _ _ _ Shared02.fact1176 Shared02.fact1221 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact393 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic38 _ _ _ Shared02.fact1219 («conditional_rule.sum-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact394 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic27 _ _ _ Shared02.fact1183 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact395 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic27 _ _ _ Shared02.fact1189 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact396 : ¬(Finite (sp0)) :=
  propLogic27 _ _ _ Shared02.fact1179 («conditional_rule.sum-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact397 : Countable (sp20) :=
  propLogic42 _ _ _ Shared03.fact872 Shared02.fact731 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact398 : Countable (sp0) :=
  propLogic56 _ _ _ Shared02.fact1178 fact397 («conditional_rule.sum-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact399 : FirstCountableTopology (sp0) :=
  propLogic56 _ _ _ Shared02.fact1180 Shared02.fact1224 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact400 : SecondCountableTopology (sp0) :=
  propLogic56 _ _ _ Shared02.fact1184 Shared02.fact1227 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact401 : ¬(BaireSpace (sp0)) :=
  propLogic38 _ _ _ Shared02.fact1217 («conditional_rule.sum-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact402 : T0Space (sp0) :=
  propLogic56 _ _ _ Shared02.fact1186 Shared02.fact1229 («conditional_rule.sum-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp20)))
private theorem fact403 : TopologyByExample.TDSpace (sp20) :=
  propLogic42 _ _ _ Shared03.fact888 Shared02.fact750 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact404 : TopologyByExample.TDSpace (sp5) :=
  propLogic31 _ _ _ Shared02.fact873 fact403 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact405 : ¬(T1Space (sp5)) :=
  propLogic34 _ _ _ Shared03.fact1122 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact406 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic34 _ _ _ Shared03.fact1102 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact407 : ¬(T2Space (sp5)) :=
  propLogic34 _ _ _ Shared03.fact1127 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact408 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic28 _ _ _ Shared02.fact1223 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact409 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic28 _ _ _ Shared02.fact1230 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact410 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic28 _ _ _ Shared02.fact1228 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact411 : AlexandrovDiscrete (sp44) :=
  propLogic12 _ _ _ Shared03.fact191 Shared03.fact677 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact412 : AlexandrovDiscrete (sp20) :=
  propLogic42 _ _ _ Shared03.fact734 fact411 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact413 : AlexandrovDiscrete (sp5) :=
  propLogic31 _ _ _ Shared03.fact1086 fact412 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact414 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic28 _ _ _ Shared02.fact1226 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact415 : TopologyByExample.BSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact1087 Shared02.fact1216 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact416 : TopologyByExample.CSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact1107 Shared02.fact1218 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact417 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact1091 Shared02.fact1222 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact418 : ¬(CompactSpace (sp5)) :=
  propLogic34 _ _ _ Shared03.fact1084 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact419 : LocallyCompactSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact1090 Shared02.fact1225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact420 : PrespectralSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact1088 Shared02.fact1221 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact421 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic28 _ _ _ Shared02.fact1219 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact422 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic34 _ _ _ Shared03.fact1105 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact423 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic34 _ _ _ Shared03.fact1101 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact424 : ¬(Finite (sp5)) :=
  propLogic34 _ _ _ Shared03.fact1094 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact425 : Countable (sp5) :=
  propLogic31 _ _ _ Shared03.fact1112 fact397 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact426 : FirstCountableTopology (sp5) :=
  propLogic31 _ _ _ Shared03.fact1096 Shared02.fact1224 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact427 : SecondCountableTopology (sp5) :=
  propLogic31 _ _ _ Shared03.fact1113 Shared02.fact1227 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact428 : ¬(BaireSpace (sp5)) :=
  propLogic28 _ _ _ Shared02.fact1217 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact429 : T0Space (sp5) :=
  propLogic31 _ _ _ Shared03.fact1117 Shared02.fact1229 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact430 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic34 _ _ _ Shared03.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact431 : ¬(T1Space (sp4)) :=
  propLogic34 _ _ _ Shared02.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact432 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic34 _ _ _ Shared02.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact433 : ¬(T2Space (sp4)) :=
  propLogic34 _ _ _ Shared02.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact434 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic28 _ _ _ Shared02.fact1223 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact435 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic28 _ _ _ Shared02.fact1230 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact436 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic28 _ _ _ Shared02.fact1228 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact437 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic34 _ _ _ Shared03.fact1199 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact438 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic28 _ _ _ Shared02.fact1226 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact439 : TopologyByExample.BSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact512 Shared02.fact1216 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact440 : TopologyByExample.CSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact515 Shared02.fact1218 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact441 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact517 Shared02.fact1222 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact442 : CompactSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact510 Shared02.fact1220 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact443 : LocallyCompactSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact516 Shared02.fact1225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact444 : PrespectralSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact513 Shared02.fact1221 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact445 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic28 _ _ _ Shared02.fact1219 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact446 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic40 _ _ _ fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact447 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic28 _ _ _ fact446 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact448 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic34 _ _ _ Shared02.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact449 : ¬(Finite (sp4)) :=
  propLogic34 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact450 : Countable (sp4) :=
  propLogic31 _ _ _ Shared03.fact519 fact397 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact451 : FirstCountableTopology (sp4) :=
  propLogic31 _ _ _ Shared03.fact1057 Shared02.fact1224 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact452 : SecondCountableTopology (sp4) :=
  propLogic31 _ _ _ Shared03.fact1056 Shared02.fact1227 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact453 : ¬(BaireSpace (sp4)) :=
  propLogic28 _ _ _ Shared02.fact1217 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact454 : T0Space (sp4) :=
  propLogic31 _ _ _ Shared03.fact526 Shared02.fact1229 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact455 : ¬(T1Space (sp20)) :=
  propLogic39 _ _ _ Shared03.fact758 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact456 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic39 _ _ _ Shared03.fact745 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact457 : ¬(T2Space (sp20)) :=
  propLogic39 _ _ _ Shared03.fact760 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact458 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic39 _ _ _ Shared03.fact764 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact459 : ¬(Finite (sp20)) :=
  propLogic39 _ _ _ Shared03.fact742 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact460 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic40 _ _ _ Shared03.fact1073 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (sp60)))
private theorem fact461 : ¬(T1Space (sp31)) :=
  propLogic39 _ _ _ Shared03.fact218 («conditional_rule.sum-t1» (X := (sp68)) (Y := (sp60)))
private theorem fact462 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic39 _ _ _ Shared03.fact214 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (sp60)))
private theorem fact463 : ¬(T2Space (sp31)) :=
  propLogic39 _ _ _ Shared03.fact219 («conditional_rule.sum-t2» (X := (sp68)) (Y := (sp60)))
private theorem fact464 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic39 _ _ _ Shared03.fact209 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (sp60)))
private theorem fact465 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic39 _ _ _ Shared03.fact213 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (sp60)))
private theorem fact466 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic39 _ _ _ Shared03.fact216 («conditional_rule.sum-sober» (X := (sp68)) (Y := (sp60)))
private theorem fact467 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic40 _ _ _ Shared01.fact724 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (sp60)))
private theorem fact468 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic39 _ _ _ Shared03.fact215 («conditional_rule.sum-scott» (X := (sp68)) (Y := (sp60)))
private theorem fact469 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic40 _ _ _ Shared01.fact727 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (sp60)))
private theorem fact470 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic40 _ _ _ Shared01.fact729 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (sp60)))
private theorem fact471 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic42 _ _ _ Shared03.fact205 Shared03.fact1041 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (sp60)))
private theorem fact472 : CompactSpace (sp31) :=
  propLogic42 _ _ _ Shared03.fact196 Shared03.fact1024 («conditional_rule.sum-compact» (X := (sp68)) (Y := (sp60)))
private theorem fact473 : LocallyCompactSpace (sp31) :=
  propLogic42 _ _ _ Shared03.fact204 Shared03.fact1060 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (sp60)))
private theorem fact474 : PrespectralSpace (sp31) :=
  propLogic42 _ _ _ Shared03.fact197 Shared01.fact738 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (sp60)))
private theorem fact475 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic42 _ _ _ Shared03.fact195 Shared03.fact1020 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (sp60)))
private theorem fact476 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic39 _ _ _ Shared03.fact200 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (sp60)))
private theorem fact477 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic39 _ _ _ Shared03.fact220 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (sp60)))
private theorem fact478 : ¬(Finite (sp31)) :=
  propLogic39 _ _ _ Shared03.fact211 («conditional_rule.sum-finite» (X := (sp68)) (Y := (sp60)))
private theorem fact479 : Countable (sp31) :=
  propLogic42 _ _ _ Shared03.fact208 Shared01.fact742 («conditional_rule.sum-countable» (X := (sp68)) (Y := (sp60)))
private theorem fact480 : FirstCountableTopology (sp31) :=
  propLogic42 _ _ _ Shared03.fact212 Shared03.fact1058 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (sp60)))
private theorem fact481 : SecondCountableTopology (sp31) :=
  propLogic42 _ _ _ Shared03.fact207 Shared02.fact1136 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (sp60)))
private theorem fact482 : ¬(BaireSpace (sp31)) :=
  propLogic40 _ _ _ Shared02.fact1118 («conditional_rule.sum-baire» (X := (sp68)) (Y := (sp60)))
private theorem fact483 : T0Space (sp31) :=
  propLogic42 _ _ _ Shared03.fact206 Shared03.fact1077 («conditional_rule.sum-t0» (X := (sp68)) (Y := (sp60)))
private theorem fact484 : TopologyByExample.TDSpace (sp58) :=
  propLogic56 _ _ _ Shared03.fact1310 Shared03.fact217 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact485 : ¬(T1Space (sp58)) :=
  propLogic38 _ _ _ Shared03.fact218 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact486 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact214 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact487 : ¬(T2Space (sp58)) :=
  propLogic38 _ _ _ Shared03.fact219 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact488 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact209 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact489 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact213 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact490 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact216 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact491 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic27 _ _ _ Shared03.fact1257 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact492 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact215 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact493 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic27 _ _ _ Shared03.fact1260 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact494 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic27 _ _ _ Shared03.fact1259 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact495 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic56 _ _ _ Shared03.fact1040 Shared03.fact205 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact496 : CompactSpace (sp58) :=
  propLogic56 _ _ _ Shared03.fact1023 Shared03.fact196 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact497 : LocallyCompactSpace (sp58) :=
  propLogic56 _ _ _ Shared03.fact1039 Shared03.fact204 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact498 : PrespectralSpace (sp58) :=
  propLogic56 _ _ _ Shared03.fact1038 Shared03.fact197 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact499 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic56 _ _ _ Shared03.fact1268 Shared03.fact195 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact500 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact200 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact501 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic38 _ _ _ Shared03.fact220 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact502 : ¬(Finite (sp58)) :=
  propLogic38 _ _ _ Shared03.fact211 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact503 : Countable (sp58) :=
  propLogic56 _ _ _ Shared02.fact229 Shared03.fact208 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact504 : FirstCountableTopology (sp58) :=
  propLogic56 _ _ _ Shared03.fact1055 Shared03.fact212 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact505 : SecondCountableTopology (sp58) :=
  propLogic56 _ _ _ Shared03.fact1054 Shared03.fact207 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact506 : ¬(BaireSpace (sp58)) :=
  propLogic27 _ _ _ Shared02.fact233 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact507 : T0Space (sp58) :=
  propLogic56 _ _ _ Shared03.fact1076 Shared03.fact206 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp68)))
private theorem fact508 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic34 _ _ _ Shared03.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact509 : ¬(T1Space (sp26)) :=
  propLogic34 _ _ _ Shared02.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact510 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic34 _ _ _ Shared02.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact511 : ¬(T2Space (sp26)) :=
  propLogic34 _ _ _ Shared02.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact512 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact209 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact513 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic28 _ _ _ fact512 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact514 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact213 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact515 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic28 _ _ _ fact514 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact516 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact216 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact517 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic28 _ _ _ fact516 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact518 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic34 _ _ _ Shared03.fact1199 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact519 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact215 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact520 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic28 _ _ _ fact519 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact521 : TopologyByExample.BSpace (sp51) :=
  propLogic31 _ _ _ Shared03.fact1202 Shared03.fact192 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact522 : TopologyByExample.BSpace (sp26) :=
  propLogic31 _ _ _ Shared03.fact512 fact521 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact523 : TopologyByExample.CSpace (sp51) :=
  propLogic31 _ _ _ Shared03.fact1206 Shared03.fact194 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact524 : TopologyByExample.CSpace (sp26) :=
  propLogic31 _ _ _ Shared03.fact515 fact523 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact525 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic31 _ _ _ Shared03.fact736 Shared03.fact205 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact526 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic31 _ _ _ Shared03.fact517 fact525 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact527 : CompactSpace (sp51) :=
  propLogic31 _ _ _ Shared03.fact730 Shared03.fact196 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact528 : CompactSpace (sp26) :=
  propLogic31 _ _ _ Shared03.fact510 fact527 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact529 : LocallyCompactSpace (sp51) :=
  propLogic31 _ _ _ Shared03.fact735 Shared03.fact204 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact530 : LocallyCompactSpace (sp26) :=
  propLogic31 _ _ _ Shared03.fact516 fact529 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact531 : PrespectralSpace (sp51) :=
  propLogic31 _ _ _ Shared03.fact732 Shared03.fact197 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact532 : PrespectralSpace (sp26) :=
  propLogic31 _ _ _ Shared03.fact513 fact531 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact533 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic31 _ _ _ Shared02.fact1196 Shared03.fact195 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact534 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic31 _ _ _ Shared02.fact362 fact533 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact535 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact200 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact536 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic28 _ _ _ fact535 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact537 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic34 _ _ _ Shared02.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact538 : ¬(Finite (sp26)) :=
  propLogic34 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact539 : Countable (sp51) :=
  propLogic31 _ _ _ Shared03.fact872 Shared03.fact208 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact540 : Countable (sp26) :=
  propLogic31 _ _ _ Shared03.fact519 fact539 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact541 : FirstCountableTopology (sp51) :=
  propLogic31 _ _ _ Shared03.fact877 Shared03.fact212 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact542 : FirstCountableTopology (sp26) :=
  propLogic31 _ _ _ Shared03.fact1057 fact541 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact543 : SecondCountableTopology (sp51) :=
  propLogic31 _ _ _ Shared03.fact885 Shared03.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact544 : SecondCountableTopology (sp26) :=
  propLogic31 _ _ _ Shared03.fact1056 fact543 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact545 : ¬(BaireSpace (sp51)) :=
  propLogic34 _ _ _ Shared03.fact724 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact546 : ¬(BaireSpace (sp26)) :=
  propLogic28 _ _ _ fact545 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact547 : T0Space (sp51) :=
  propLogic31 _ _ _ Shared03.fact752 Shared03.fact206 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact548 : T0Space (sp26) :=
  propLogic31 _ _ _ Shared03.fact526 fact547 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact549 : TopologyByExample.TDSpace (sp51) :=
  propLogic31 _ _ _ Shared03.fact888 Shared03.fact217 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact550 : ¬(T1Space (sp51)) :=
  propLogic28 _ _ _ Shared03.fact218 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact551 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact214 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact552 : ¬(T2Space (sp51)) :=
  propLogic28 _ _ _ Shared03.fact219 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact553 : AlexandrovDiscrete (sp51) :=
  propLogic31 _ _ _ Shared03.fact734 Shared03.fact191 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact554 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact220 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact555 : ¬(Finite (sp51)) :=
  propLogic28 _ _ _ Shared03.fact211 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact556 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic39 _ _ _ Shared03.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact557 : ¬(T1Space (sp39)) :=
  propLogic39 _ _ _ Shared02.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact558 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic39 _ _ _ Shared02.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact559 : ¬(T2Space (sp39)) :=
  propLogic39 _ _ _ Shared02.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact560 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic40 _ _ _ Shared01.fact779 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact561 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic40 _ _ _ Shared01.fact788 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact562 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic40 _ _ _ Shared01.fact785 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact563 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic39 _ _ _ Shared03.fact1199 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact564 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic40 _ _ _ Shared01.fact782 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact565 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic40 _ _ _ Shared01.fact770 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact566 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic40 _ _ _ Shared01.fact772 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact567 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic42 _ _ _ Shared03.fact517 Shared01.fact777 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact568 : CompactSpace (sp39) :=
  propLogic42 _ _ _ Shared03.fact510 Shared01.fact775 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact569 : LocallyCompactSpace (sp39) :=
  propLogic42 _ _ _ Shared03.fact516 Shared01.fact781 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact570 : PrespectralSpace (sp39) :=
  propLogic42 _ _ _ Shared03.fact513 Shared01.fact776 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact571 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic42 _ _ _ Shared02.fact362 Shared01.fact774 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact572 : TopologicalSpace.NoetherianSpace (sp39) :=
  propLogic42 _ _ _ Shared03.fact506 Shared01.fact773 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact573 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic39 _ _ _ Shared02.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact574 : ¬(Finite (sp39)) :=
  propLogic39 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact575 : Countable (sp39) :=
  propLogic42 _ _ _ Shared03.fact519 Shared01.fact778 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact576 : FirstCountableTopology (sp39) :=
  propLogic42 _ _ _ Shared03.fact1057 Shared01.fact780 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact577 : SecondCountableTopology (sp39) :=
  propLogic42 _ _ _ Shared03.fact1056 Shared01.fact784 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact578 : ¬(BaireSpace (sp39)) :=
  propLogic40 _ _ _ Shared01.fact771 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact579 : T0Space (sp39) :=
  propLogic42 _ _ _ Shared03.fact526 Shared01.fact787 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition580 : Nonempty (CofiniteTopology ℕ) := by
  have h1178 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1178
  have h1177 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1178
    exact (inferInstance))
  exact h1177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition581 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1180 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1180
private theorem fact582 : ¬(T1Space (sp61)) :=
  have _h1179 : Nonempty (CofiniteTopology ℕ) := condition580
  have _h1181 : Nonempty TopologyByExample.NatUpperSpace := condition581
  propLogic38 _ _ _ Shared03.fact758 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact583 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1184 : Nonempty (CofiniteTopology ℕ) := condition580
  have _h1185 : Nonempty TopologyByExample.NatUpperSpace := condition581
  propLogic58 _ _ _ Shared02.fact252 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact584 : ¬(T2Space (sp61)) :=
  have _h1188 : Nonempty (CofiniteTopology ℕ) := condition580
  have _h1189 : Nonempty TopologyByExample.NatUpperSpace := condition581
  propLogic27 _ _ _ Shared02.fact256 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact585 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1192 : Nonempty (CofiniteTopology ℕ) := condition580
  have _h1193 : Nonempty TopologyByExample.NatUpperSpace := condition581
  propLogic27 _ _ _ Shared02.fact258 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact586 : ¬(Finite (sp61)) :=
  have _h1196 : Nonempty (CofiniteTopology ℕ) := condition580
  have _h1197 : Nonempty TopologyByExample.NatUpperSpace := condition581
  propLogic27 _ _ _ Shared03.fact1299 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact587 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact588 : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic32 _ _ Shared03.fact1018 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact589 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic28 _ _ _ Shared01.fact1132 («conditional_rule.sum-t-d» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact590 : ¬(T1Space (sp28)) :=
  propLogic28 _ _ _ Shared01.fact1134 («conditional_rule.sum-t1» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact591 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic28 _ _ _ Shared01.fact1130 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact592 : ¬(TopologyByExample.SoberSpace (sp69)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
private theorem fact593 : ¬(T2Space (sp69)) :=
  propLogic2 _ _ fact592 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp69)))
private theorem fact594 : ¬(T2Space (sp28)) :=
  propLogic34 _ _ _ fact593 («conditional_rule.sum-t2» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact595 : T1Space (sp69) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
private theorem fact596 : TopologyByExample.DSpace (sp69) :=
  propLogic0 _ _ fact595 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp69)))
private theorem fact597 : TopologyByExample.DSpace (sp28) :=
  propLogic31 _ _ _ fact596 Shared01.fact1127 («conditional_rule.sum-d-space» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact598 : TopologyByExample.AnticompactSpace (sp69) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact599 : TopologyByExample.KCSpace (sp69) :=
  propLogic10 _ _ _ fact598 fact595 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (sp69)))
private theorem fact600 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic3 _ _ fact599 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp69)))
private theorem fact601 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic31 _ _ _ fact600 Shared01.fact1137 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact602 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic34 _ _ _ fact592 («conditional_rule.sum-sober» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact603 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp69)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem fact604 : ¬(DiscreteTopology (sp69)) :=
  propLogic2 _ _ fact603 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (sp69)))
private theorem fact605 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic35 _ _ _ fact595 fact604 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp69)))
private theorem fact606 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic34 _ _ _ fact605 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact607 : TopologyByExample.TDSpace (sp69) :=
  propLogic0 _ _ fact595 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp69)))
private theorem fact608 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic13 _ _ _ fact607 fact605 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp69)))
private theorem fact609 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic34 _ _ _ fact608 («conditional_rule.sum-scott» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact610 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic44 _ _ _ fact596 fact592 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (sp69)))
private theorem fact611 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic1 _ _ fact610 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp69)))
private theorem fact612 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic34 _ _ _ fact611 («conditional_rule.sum-b-space» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact613 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic34 _ _ _ fact610 («conditional_rule.sum-c-space» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact614 : T0Space (sp69) :=
  propLogic0 _ _ fact595 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (sp69)))
private theorem fact615 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic111 _ _ _ _ fact614 fact600 fact592 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (sp69)))
private theorem fact616 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic34 _ _ _ fact615 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact617 : ¬(Finite (sp69)) :=
  propLogic2 _ _ fact603 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp69)))
private theorem fact618 : ¬(CompactSpace (sp69)) :=
  propLogic55 _ _ _ fact598 fact617 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (sp69)))
private theorem fact619 : ¬(CompactSpace (sp28)) :=
  propLogic34 _ _ _ fact618 («conditional_rule.sum-compact» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact620 : ¬(WeaklyLocallyCompactSpace (sp69)) :=
  propLogic4 _ _ _ _ fact598 fact595 fact604 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (sp69)))
private theorem fact621 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic1 _ _ fact620 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp69)))
private theorem fact622 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic34 _ _ _ fact621 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact623 : ¬(PrespectralSpace (sp69)) :=
  propLogic1 _ _ fact621 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp69)))
private theorem fact624 : ¬(PrespectralSpace (sp28)) :=
  propLogic34 _ _ _ fact623 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact625 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic28 _ _ _ Shared01.fact1124 («conditional_rule.sum-coherent» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact626 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic24 _ _ _ fact599 fact617 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (sp69)))
private theorem fact627 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic34 _ _ _ fact626 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact628 : ¬(TotallySeparatedSpace (sp69)) :=
  propLogic2 _ _ fact593 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp69)))
private theorem fact629 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic7 _ _ _ fact614 fact628 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (sp69)))
private theorem fact630 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic34 _ _ _ fact629 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact631 : ¬(Finite (sp28)) :=
  propLogic34 _ _ _ fact617 («conditional_rule.sum-finite» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact632 : ¬(TopologicalSpace.SeparableSpace (sp69)) :=
  have h1286 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1286
  (by
    let X := ℝ
    let h_uncountable := h1286
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
private theorem fact633 : ¬(Countable (sp69)) :=
  propLogic1 _ _ fact632 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp69)))
private theorem fact634 : ¬(Countable (sp28)) :=
  propLogic34 _ _ _ fact633 («conditional_rule.sum-countable» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact635 : TopologyByExample.SequentiallyDiscreteSpace (sp69) :=
  propLogic10 _ _ _ fact598 fact595 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (sp69)))
private theorem fact636 : ¬(FrechetUrysohnSpace (sp69)) :=
  propLogic13 _ _ _ fact635 fact604 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (sp69)))
private theorem fact637 : ¬(FirstCountableTopology (sp69)) :=
  propLogic1 _ _ fact636 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp69)))
private theorem fact638 : ¬(FirstCountableTopology (sp28)) :=
  propLogic34 _ _ _ fact637 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact639 : ¬(SecondCountableTopology (sp69)) :=
  propLogic1 _ _ fact632 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (sp69)))
private theorem fact640 : ¬(SecondCountableTopology (sp28)) :=
  propLogic34 _ _ _ fact639 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact641 : BaireSpace (sp69) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
private theorem fact642 : BaireSpace (sp28) :=
  propLogic31 _ _ _ fact641 Shared01.fact1123 («conditional_rule.sum-baire» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact643 : T0Space (sp28) :=
  propLogic31 _ _ _ fact614 Shared01.fact1133 («conditional_rule.sum-t0» (X := (sp69)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact644 : TopologyByExample.TDSpace (sp55) :=
  propLogic31 _ _ _ Shared01.fact1053 fact607 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact645 : TopologyByExample.TDSpace (sp30) :=
  propLogic32 _ _ fact644 («conditional_rule.closed-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition646 : Nonempty TopologyByExample.Telophase := by
  have h1311 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h1311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition647 : Nonempty (sp55) := by
  have h1312 : Nonempty TopologyByExample.Telophase := condition646
  let : Nonempty TopologyByExample.Telophase := h1312
  have h1310 : Nonempty (sp55) := inferInstance
  exact h1310
private theorem fact648 : ¬(T1Space (sp30)) :=
  have _h1313 : Nonempty (sp55) := condition647
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact649 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h1316 : Nonempty (sp55) := condition647
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact650 : ¬(T2Space (sp30)) :=
  have _h1319 : Nonempty (sp55) := condition647
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact651 : TopologyByExample.DSpace (sp55) :=
  propLogic31 _ _ _ Shared01.fact1065 fact596 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact652 : TopologyByExample.DSpace (sp30) :=
  propLogic32 _ _ fact651 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact653 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic31 _ _ _ Shared01.fact1084 fact600 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact654 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic32 _ _ fact653 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact655 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic28 _ _ _ fact592 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact656 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic30 _ _ fact655 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact657 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic28 _ _ _ fact605 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact658 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic29 _ _ fact657 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact659 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic28 _ _ _ fact608 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact660 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic36 _ _ _ fact659 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact661 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic28 _ _ _ fact611 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact662 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic30 _ _ fact661 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact663 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic28 _ _ _ fact610 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact664 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic30 _ _ fact663 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact665 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic28 _ _ _ fact615 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact666 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic30 _ _ fact665 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact667 : ¬(CompactSpace (sp55)) :=
  propLogic28 _ _ _ fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact668 : ¬(CompactSpace (sp30)) :=
  propLogic30 _ _ fact667 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact669 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic28 _ _ _ fact621 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact670 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic30 _ _ fact669 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact671 : ¬(PrespectralSpace (sp55)) :=
  propLogic28 _ _ _ fact623 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact672 : ¬(PrespectralSpace (sp30)) :=
  propLogic30 _ _ fact671 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact673 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic34 _ _ _ Shared01.fact1057 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact674 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic30 _ _ fact673 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact675 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic28 _ _ _ fact626 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact676 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic30 _ _ fact675 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact677 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h1374 : Nonempty (sp55) := condition647
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact678 : ¬(Finite (sp55)) :=
  propLogic28 _ _ _ fact617 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact679 : ¬(Finite (sp30)) :=
  propLogic30 _ _ fact678 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact680 : ¬(Countable (sp55)) :=
  propLogic28 _ _ _ fact633 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact681 : ¬(Countable (sp30)) :=
  propLogic30 _ _ fact680 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact682 : ¬(FirstCountableTopology (sp55)) :=
  propLogic28 _ _ _ fact637 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact683 : ¬(FirstCountableTopology (sp30)) :=
  propLogic30 _ _ fact682 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact684 : ¬(SecondCountableTopology (sp55)) :=
  propLogic28 _ _ _ fact639 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact685 : ¬(SecondCountableTopology (sp30)) :=
  propLogic30 _ _ fact684 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact686 : BaireSpace (sp30) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact687 : T0Space (sp55) :=
  propLogic31 _ _ _ Shared01.fact1079 fact614 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact688 : T0Space (sp30) :=
  propLogic32 _ _ fact687 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact689 : T1Space (sp55) :=
  propLogic31 _ _ _ Shared01.fact1052 fact595 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact690 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic34 _ _ _ Shared01.fact1532 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact691 : ¬(T2Space (sp55)) :=
  propLogic28 _ _ _ fact593 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact692 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic28 _ _ _ fact629 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact693 : BaireSpace (sp55) :=
  propLogic31 _ _ _ Shared01.fact1048 fact641 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp69)))
private theorem fact694 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic30 _ _ fact589 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition695 : Nonempty (sp69) := by
  have h1413 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1413
  have h1412 : Nonempty (sp69) := (by
    let X := ℝ
    let h_uncountable := h1413
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h1412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition696 : Nonempty (sp28) := by
  have h1414 : Nonempty (sp69) := condition695
  let : Nonempty (sp69) := h1414
  have h1411 : Nonempty (sp28) := inferInstance
  exact h1411
private theorem fact697 : ¬(T1Space (sp9)) :=
  have _h1415 : Nonempty (sp28) := condition696
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact698 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h1418 : Nonempty (sp28) := condition696
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact699 : ¬(T2Space (sp9)) :=
  have _h1421 : Nonempty (sp28) := condition696
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact700 : TopologyByExample.DSpace (sp9) :=
  propLogic32 _ _ fact597 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact701 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic32 _ _ fact601 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact702 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic30 _ _ fact602 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact703 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic30 _ _ fact606 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact704 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic30 _ _ fact609 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact705 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic30 _ _ fact612 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact706 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic30 _ _ fact613 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact707 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic30 _ _ fact616 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact708 : CompactSpace (sp9) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact709 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic30 _ _ fact622 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact710 : ¬(PrespectralSpace (sp9)) :=
  propLogic30 _ _ fact624 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact711 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic30 _ _ fact625 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact712 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic30 _ _ fact627 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact713 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1450 : Nonempty (sp28) := condition696
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact714 : ¬(Finite (sp9)) :=
  propLogic30 _ _ fact631 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact715 : ¬(Countable (sp9)) :=
  propLogic30 _ _ fact634 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact716 : ¬(FirstCountableTopology (sp9)) :=
  propLogic30 _ _ fact638 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact717 : ¬(SecondCountableTopology (sp9)) :=
  propLogic30 _ _ fact640 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact718 : BaireSpace (sp9) :=
  propLogic32 _ _ fact642 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact719 : T0Space (sp9) :=
  propLogic32 _ _ fact643 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact720 : TopologyByExample.TDSpace (sp32) :=
  propLogic32 _ _ fact644 («conditional_rule.open-extension-t-d» (X := (sp55)))
private theorem fact721 : ¬(T1Space (sp32)) :=
  have _h1467 : Nonempty (sp55) := condition647
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact722 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h1470 : Nonempty (sp55) := condition647
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact723 : ¬(T2Space (sp32)) :=
  have _h1473 : Nonempty (sp55) := condition647
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact724 : TopologyByExample.DSpace (sp32) :=
  propLogic32 _ _ fact651 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact725 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic32 _ _ fact653 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact726 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic30 _ _ fact655 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact727 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic30 _ _ fact657 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact728 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic30 _ _ fact659 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact729 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic30 _ _ fact661 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact730 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic30 _ _ fact663 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact731 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic30 _ _ fact665 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact732 : CompactSpace (sp32) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact733 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic30 _ _ fact669 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact734 : ¬(PrespectralSpace (sp32)) :=
  propLogic30 _ _ fact671 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact735 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic30 _ _ fact673 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact736 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic30 _ _ fact675 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact737 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h1502 : Nonempty (sp55) := condition647
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact738 : ¬(Finite (sp32)) :=
  propLogic30 _ _ fact678 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact739 : ¬(Countable (sp32)) :=
  propLogic30 _ _ fact680 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact740 : ¬(FirstCountableTopology (sp32)) :=
  propLogic30 _ _ fact682 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact741 : ¬(SecondCountableTopology (sp32)) :=
  propLogic30 _ _ fact684 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact742 : BaireSpace (sp32) :=
  propLogic32 _ _ fact693 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact743 : T0Space (sp32) :=
  propLogic32 _ _ fact687 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact744 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic34 _ _ _ Shared03.fact177 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact745 : ¬(T1Space (sp53)) :=
  propLogic34 _ _ _ Shared03.fact937 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact746 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic34 _ _ _ Shared03.fact936 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact747 : ¬(T2Space (sp53)) :=
  propLogic28 _ _ _ fact593 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact748 : TopologyByExample.DSpace (sp53) :=
  propLogic31 _ _ _ Shared03.fact142 fact596 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact749 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic31 _ _ _ Shared03.fact141 fact600 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact750 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic28 _ _ _ fact592 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact751 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic28 _ _ _ fact605 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact752 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic28 _ _ _ fact608 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact753 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic28 _ _ _ fact611 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact754 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic28 _ _ _ fact610 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact755 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic28 _ _ _ fact615 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact756 : ¬(CompactSpace (sp53)) :=
  propLogic28 _ _ _ fact618 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact757 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic28 _ _ _ fact621 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact758 : ¬(PrespectralSpace (sp53)) :=
  propLogic28 _ _ _ fact623 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact759 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic0 _ _ fact599 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp69)))
private theorem fact760 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic31 _ _ _ Shared03.fact934 fact759 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact761 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic28 _ _ _ fact626 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact762 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic28 _ _ _ fact629 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact763 : ¬(Finite (sp53)) :=
  propLogic28 _ _ _ fact617 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact764 : ¬(Countable (sp53)) :=
  propLogic28 _ _ _ fact633 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact765 : ¬(FirstCountableTopology (sp53)) :=
  propLogic28 _ _ _ fact637 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact766 : ¬(SecondCountableTopology (sp53)) :=
  propLogic28 _ _ _ fact639 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact767 : BaireSpace (sp53) :=
  propLogic31 _ _ _ Shared03.fact933 fact641 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact768 : T0Space (sp53) :=
  propLogic31 _ _ _ Shared03.fact139 fact614 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp69)))
private theorem fact769 : TopologyByExample.TDSpace (sp54) :=
  propLogic21 _ _ fact607 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact770 : ¬(T1Space (sp54)) :=
  have _h1569 : Nonempty (sp69) := condition695
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact771 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1572 : Nonempty (sp69) := condition695
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact772 : ¬(T2Space (sp54)) :=
  have _h1575 : Nonempty (sp69) := condition695
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact773 : TopologyByExample.DSpace (sp54) :=
  propLogic21 _ _ fact596 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact774 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic21 _ _ fact600 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact775 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic17 _ _ fact592 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact776 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic18 _ _ fact605 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact777 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic108 _ _ _ fact608 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact778 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic17 _ _ fact611 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact779 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic17 _ _ fact610 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact780 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic17 _ _ fact615 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact781 : ¬(CompactSpace (sp54)) :=
  propLogic17 _ _ fact618 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact782 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic17 _ _ fact621 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact783 : ¬(PrespectralSpace (sp54)) :=
  propLogic17 _ _ fact623 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact784 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic21 _ _ fact759 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact785 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic17 _ _ fact626 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact786 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1604 : Nonempty (sp69) := condition695
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact787 : ¬(Finite (sp54)) :=
  propLogic17 _ _ fact617 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact788 : ¬(Countable (sp54)) :=
  propLogic17 _ _ fact633 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact789 : ¬(FirstCountableTopology (sp54)) :=
  propLogic17 _ _ fact637 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact790 : ¬(SecondCountableTopology (sp54)) :=
  propLogic17 _ _ fact639 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact791 : BaireSpace (sp54) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact792 : T0Space (sp54) :=
  propLogic21 _ _ fact614 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact793 : TopologyByExample.TDSpace (sp48) :=
  propLogic56 _ _ _ Shared01.fact515 fact607 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact794 : T1Space (sp48) :=
  propLogic56 _ _ _ Shared01.fact505 fact595 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact795 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic27 _ _ _ Shared01.fact511 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact796 : ¬(T2Space (sp48)) :=
  propLogic38 _ _ _ fact593 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact797 : TopologyByExample.DSpace (sp48) :=
  propLogic56 _ _ _ Shared01.fact506 fact596 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact798 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic56 _ _ _ Shared01.fact519 fact600 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact799 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic38 _ _ _ fact592 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact800 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic38 _ _ _ fact605 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact801 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic38 _ _ _ fact608 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact802 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic38 _ _ _ fact611 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact803 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic38 _ _ _ fact610 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact804 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic38 _ _ _ fact615 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact805 : ¬(CompactSpace (sp48)) :=
  propLogic38 _ _ _ fact618 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact806 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic38 _ _ _ fact621 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact807 : ¬(PrespectralSpace (sp48)) :=
  propLogic38 _ _ _ fact623 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact808 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic56 _ _ _ Shared01.fact495 fact759 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact809 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic38 _ _ _ fact626 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact810 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic38 _ _ _ fact629 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact811 : ¬(Finite (sp48)) :=
  propLogic38 _ _ _ fact617 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact812 : ¬(Countable (sp48)) :=
  propLogic38 _ _ _ fact633 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact813 : ¬(FirstCountableTopology (sp48)) :=
  propLogic38 _ _ _ fact637 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact814 : ¬(SecondCountableTopology (sp48)) :=
  propLogic38 _ _ _ fact639 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact815 : BaireSpace (sp48) :=
  propLogic56 _ _ _ Shared01.fact493 fact641 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact816 : T0Space (sp48) :=
  propLogic56 _ _ _ Shared01.fact517 fact614 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact817 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic30 _ _ fact744 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition818 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1670 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition819 : Nonempty (sp53) := by
  have h1671 : Nonempty TopologyByExample.SpecRealSpace := condition818
  let : Nonempty TopologyByExample.SpecRealSpace := h1671
  have h1669 : Nonempty (sp53) := inferInstance
  exact h1669
private theorem fact820 : ¬(T1Space (sp29)) :=
  have _h1672 : Nonempty (sp53) := condition819
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact821 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1675 : Nonempty (sp53) := condition819
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact822 : ¬(T2Space (sp29)) :=
  have _h1678 : Nonempty (sp53) := condition819
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact823 : TopologyByExample.DSpace (sp29) :=
  propLogic32 _ _ fact748 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact824 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic32 _ _ fact749 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact825 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic30 _ _ fact750 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact826 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic30 _ _ fact751 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact827 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic30 _ _ fact752 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact828 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic30 _ _ fact753 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact829 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic30 _ _ fact754 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact830 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic30 _ _ fact755 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact831 : CompactSpace (sp29) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact832 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic30 _ _ fact757 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact833 : ¬(PrespectralSpace (sp29)) :=
  propLogic30 _ _ fact758 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact834 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic32 _ _ fact760 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact835 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic30 _ _ fact761 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact836 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1707 : Nonempty (sp53) := condition819
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact837 : ¬(Finite (sp29)) :=
  propLogic30 _ _ fact763 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact838 : ¬(Countable (sp29)) :=
  propLogic30 _ _ fact764 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact839 : ¬(FirstCountableTopology (sp29)) :=
  propLogic30 _ _ fact765 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact840 : ¬(SecondCountableTopology (sp29)) :=
  propLogic30 _ _ fact766 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact841 : BaireSpace (sp29) :=
  propLogic32 _ _ fact767 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact842 : T0Space (sp29) :=
  propLogic32 _ _ fact768 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact843 : TopologyByExample.TDSpace (sp57) :=
  propLogic32 _ _ fact607 («conditional_rule.open-extension-t-d» (X := (sp69)))
private theorem fact844 : ¬(T1Space (sp57)) :=
  have _h1724 : Nonempty (sp69) := condition695
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact845 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h1727 : Nonempty (sp69) := condition695
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact846 : ¬(T2Space (sp57)) :=
  have _h1730 : Nonempty (sp69) := condition695
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact847 : TopologyByExample.DSpace (sp57) :=
  propLogic32 _ _ fact596 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact848 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic32 _ _ fact600 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact849 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic30 _ _ fact592 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact850 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic30 _ _ fact605 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact851 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic30 _ _ fact608 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact852 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic30 _ _ fact611 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact853 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic30 _ _ fact610 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact854 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic30 _ _ fact615 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact855 : CompactSpace (sp57) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact856 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic30 _ _ fact621 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact857 : ¬(PrespectralSpace (sp57)) :=
  propLogic30 _ _ fact623 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact858 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic32 _ _ fact759 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact859 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic30 _ _ fact626 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact860 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h1759 : Nonempty (sp69) := condition695
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact861 : ¬(Finite (sp57)) :=
  propLogic30 _ _ fact617 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact862 : ¬(Countable (sp57)) :=
  propLogic30 _ _ fact633 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact863 : ¬(FirstCountableTopology (sp57)) :=
  propLogic30 _ _ fact637 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact864 : ¬(SecondCountableTopology (sp57)) :=
  propLogic30 _ _ fact639 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact865 : BaireSpace (sp57) :=
  propLogic32 _ _ fact641 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact866 : T0Space (sp57) :=
  propLogic32 _ _ fact614 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact867 : PrespectralSpace (TopologyByExample.ClosedExtension (sp15)) :=
  propLogic32 _ _ fact3 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact868 : TopologyByExample.TDSpace (sp21) :=
  propLogic32 _ _ fact6 («conditional_rule.closed-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition869 : Nonempty (sp43) := by
  have h1779 : Nonempty (sp68) := condition217
  let : Nonempty (sp68) := h1779
  have h1778 : Nonempty (sp43) := inferInstance
  exact h1778
private theorem fact870 : ¬(T1Space (sp21)) :=
  have _h1780 : Nonempty (sp43) := condition869
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact871 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1783 : Nonempty (sp43) := condition869
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact872 : ¬(T2Space (sp21)) :=
  have _h1786 : Nonempty (sp43) := condition869
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact873 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic30 _ _ fact10 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact874 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic30 _ _ fact11 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact875 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic30 _ _ fact12 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact876 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic29 _ _ fact13 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact877 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic36 _ _ _ fact14 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact878 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic30 _ _ fact15 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact879 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic30 _ _ fact16 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact880 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic32 _ _ fact17 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact881 : CompactSpace (sp21) :=
  propLogic32 _ _ fact18 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact882 : LocallyCompactSpace (sp21) :=
  propLogic32 _ _ fact19 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact883 : PrespectralSpace (sp21) :=
  propLogic32 _ _ fact20 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact884 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic32 _ _ fact21 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact885 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic30 _ _ fact22 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact886 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1815 : Nonempty (sp43) := condition869
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact887 : ¬(Finite (sp21)) :=
  propLogic30 _ _ fact24 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact888 : Countable (sp21) :=
  propLogic32 _ _ fact25 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact889 : ¬(FirstCountableTopology (sp21)) :=
  propLogic30 _ _ fact26 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact890 : ¬(SecondCountableTopology (sp21)) :=
  propLogic30 _ _ fact27 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact891 : BaireSpace (sp21) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact892 : T0Space (sp21) :=
  propLogic32 _ _ fact29 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact893 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic30 _ _ fact30 («conditional_rule.closed-extension-t-d» (X := (sp13)))
private theorem fact894 : ¬(T1Space (sp1)) :=
  have _h1832 : Nonempty (sp13) := condition56
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp13)))
private theorem fact895 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h1835 : Nonempty (sp13) := condition56
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp13)))
private theorem fact896 : ¬(T2Space (sp1)) :=
  have _h1838 : Nonempty (sp13) := condition56
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp13)))
private theorem fact897 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic30 _ _ fact34 («conditional_rule.closed-extension-d-space» (X := (sp13)))
private theorem fact898 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic30 _ _ fact35 («conditional_rule.closed-extension-well-filtered» (X := (sp13)))
private theorem fact899 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic30 _ _ fact36 («conditional_rule.closed-extension-sober» (X := (sp13)))
private theorem fact900 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic29 _ _ fact37 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp13)))
private theorem fact901 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic36 _ _ _ fact38 («conditional_rule.closed-extension-scott» (X := (sp13)))
private theorem fact902 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic30 _ _ fact39 («conditional_rule.closed-extension-b-space» (X := (sp13)))
private theorem fact903 : TopologyByExample.CSpace (sp1) :=
  propLogic32 _ _ fact40 («conditional_rule.closed-extension-c-space» (X := (sp13)))
private theorem fact904 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic32 _ _ fact41 («conditional_rule.closed-extension-core-compact» (X := (sp13)))
private theorem fact905 : ¬(CompactSpace (sp1)) :=
  propLogic30 _ _ fact42 («conditional_rule.closed-extension-compact» (X := (sp13)))
private theorem fact906 : LocallyCompactSpace (sp1) :=
  propLogic32 _ _ fact43 («conditional_rule.closed-extension-locally-compact» (X := (sp13)))
private theorem fact907 : ¬(PrespectralSpace (sp1)) :=
  propLogic30 _ _ fact44 («conditional_rule.closed-extension-compact-open-basis» (X := (sp13)))
private theorem fact908 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic30 _ _ fact45 («conditional_rule.closed-extension-coherent» (X := (sp13)))
private theorem fact909 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic30 _ _ fact46 («conditional_rule.closed-extension-noetherian» (X := (sp13)))
private theorem fact910 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h1867 : Nonempty (sp13) := condition56
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp13)))
private theorem fact911 : ¬(Finite (sp1)) :=
  propLogic30 _ _ fact48 («conditional_rule.closed-extension-finite» (X := (sp13)))
private theorem fact912 : ¬(Countable (sp1)) :=
  propLogic30 _ _ fact49 («conditional_rule.closed-extension-countable» (X := (sp13)))
private theorem fact913 : FirstCountableTopology (sp1) :=
  propLogic32 _ _ fact50 («conditional_rule.closed-extension-first-countable» (X := (sp13)))
private theorem fact914 : ¬(SecondCountableTopology (sp1)) :=
  propLogic30 _ _ fact51 («conditional_rule.closed-extension-second-countable» (X := (sp13)))
private theorem fact915 : BaireSpace (sp1) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp13)))
private theorem fact916 : T0Space (sp1) :=
  propLogic32 _ _ fact53 («conditional_rule.closed-extension-t0» (X := (sp13)))
private theorem fact917 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic39 _ _ _ Shared03.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact918 : ¬(T1Space (sp14)) :=
  propLogic39 _ _ _ Shared02.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact919 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic39 _ _ _ Shared02.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact920 : ¬(T2Space (sp14)) :=
  propLogic39 _ _ _ Shared02.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact921 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic40 _ _ _ Shared03.fact561 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact922 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic40 _ _ _ Shared03.fact591 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact923 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic40 _ _ _ Shared03.fact581 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact924 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic39 _ _ _ Shared03.fact1199 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact925 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic40 _ _ _ Shared03.fact574 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact926 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic40 _ _ _ Shared03.fact537 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact927 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic40 _ _ _ Shared03.fact544 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact928 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic42 _ _ _ Shared03.fact517 Shared03.fact557 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact929 : CompactSpace (sp14) :=
  propLogic42 _ _ _ Shared03.fact510 Shared03.fact549 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact930 : LocallyCompactSpace (sp14) :=
  propLogic42 _ _ _ Shared03.fact516 Shared03.fact570 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact931 : PrespectralSpace (sp14) :=
  propLogic42 _ _ _ Shared03.fact513 Shared03.fact552 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact932 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic40 _ _ _ Shared03.fact546 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact933 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic40 _ _ _ Shared03.fact572 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact934 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic39 _ _ _ Shared02.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact935 : ¬(Finite (sp14)) :=
  propLogic39 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact936 : ¬(Countable (sp14)) :=
  propLogic40 _ _ _ Shared03.fact559 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact937 : FirstCountableTopology (sp14) :=
  propLogic42 _ _ _ Shared03.fact1057 Shared03.fact567 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact938 : ¬(SecondCountableTopology (sp14)) :=
  propLogic40 _ _ _ Shared03.fact577 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact939 : BaireSpace (sp14) :=
  propLogic42 _ _ _ Shared02.fact361 Shared03.fact543 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact940 : T0Space (sp14) :=
  propLogic42 _ _ _ Shared03.fact526 Shared03.fact586 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact941 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic39 _ _ _ Shared03.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact942 : ¬(T1Space (sp11)) :=
  propLogic39 _ _ _ Shared02.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact943 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic39 _ _ _ Shared02.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact944 : ¬(T2Space (sp11)) :=
  propLogic39 _ _ _ Shared02.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact945 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic40 _ _ _ Shared02.fact775 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact946 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic40 _ _ _ Shared02.fact789 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact947 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic40 _ _ _ Shared02.fact784 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact948 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic39 _ _ _ Shared03.fact1199 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact949 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic40 _ _ _ Shared02.fact782 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact950 : TopologyByExample.BSpace (sp11) :=
  propLogic42 _ _ _ Shared03.fact512 Shared02.fact766 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact951 : TopologyByExample.CSpace (sp11) :=
  propLogic42 _ _ _ Shared03.fact515 Shared02.fact769 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact952 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic42 _ _ _ Shared03.fact517 Shared02.fact773 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact953 : CompactSpace (sp11) :=
  propLogic42 _ _ _ Shared03.fact510 Shared02.fact771 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact954 : LocallyCompactSpace (sp11) :=
  propLogic42 _ _ _ Shared03.fact516 Shared02.fact779 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact955 : PrespectralSpace (sp11) :=
  propLogic42 _ _ _ Shared03.fact513 Shared02.fact772 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact956 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic40 _ _ _ Shared02.fact770 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact957 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic40 _ _ _ Shared02.fact781 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact958 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic39 _ _ _ Shared02.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact959 : ¬(Finite (sp11)) :=
  propLogic39 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact960 : ¬(Countable (sp11)) :=
  propLogic40 _ _ _ Shared02.fact774 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact961 : FirstCountableTopology (sp11) :=
  propLogic42 _ _ _ Shared03.fact1057 Shared02.fact777 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact962 : ¬(SecondCountableTopology (sp11)) :=
  propLogic40 _ _ _ Shared02.fact783 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact963 : BaireSpace (sp11) :=
  propLogic42 _ _ _ Shared02.fact361 Shared02.fact768 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact964 : T0Space (sp11) :=
  propLogic42 _ _ _ Shared03.fact526 Shared02.fact786 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact965 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic30 _ _ fact128 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact966 : ¬(T1Space (sp24)) :=
  have _h1980 : Nonempty (sp46) := condition153
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact967 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h1983 : Nonempty (sp46) := condition153
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact968 : ¬(T2Space (sp24)) :=
  have _h1986 : Nonempty (sp46) := condition153
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact969 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic30 _ _ fact132 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact970 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic30 _ _ fact133 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact971 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic30 _ _ fact134 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact972 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic29 _ _ fact135 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact973 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic36 _ _ _ fact136 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact974 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic30 _ _ fact137 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact975 : TopologyByExample.CSpace (sp24) :=
  propLogic32 _ _ fact138 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact976 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic32 _ _ fact139 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact977 : ¬(CompactSpace (sp24)) :=
  propLogic30 _ _ fact140 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact978 : LocallyCompactSpace (sp24) :=
  propLogic32 _ _ fact141 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact979 : ¬(PrespectralSpace (sp24)) :=
  propLogic30 _ _ fact142 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact980 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic32 _ _ fact143 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact981 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic30 _ _ fact144 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact982 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h2015 : Nonempty (sp46) := condition153
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact983 : ¬(Finite (sp24)) :=
  propLogic30 _ _ fact146 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact984 : ¬(Countable (sp24)) :=
  propLogic30 _ _ fact147 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact985 : FirstCountableTopology (sp24) :=
  propLogic32 _ _ fact148 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact986 : ¬(SecondCountableTopology (sp24)) :=
  propLogic30 _ _ fact149 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact987 : BaireSpace (sp24) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact988 : T0Space (sp24) :=
  propLogic32 _ _ fact151 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact989 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic30 _ _ fact201 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact990 : ¬(T1Space (sp6)) :=
  have _h2032 : Nonempty (sp18) := condition230
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact991 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2035 : Nonempty (sp18) := condition230
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact992 : ¬(T2Space (sp6)) :=
  have _h2038 : Nonempty (sp18) := condition230
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact993 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic30 _ _ fact205 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact994 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic30 _ _ fact206 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact995 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic30 _ _ fact207 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact996 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic29 _ _ fact208 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact997 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic36 _ _ _ fact209 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact998 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic30 _ _ fact210 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact999 : TopologyByExample.CSpace (sp6) :=
  propLogic32 _ _ fact211 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1000 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic32 _ _ fact212 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1001 : ¬(CompactSpace (sp6)) :=
  propLogic30 _ _ fact213 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1002 : LocallyCompactSpace (sp6) :=
  propLogic32 _ _ fact214 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1003 : ¬(PrespectralSpace (sp6)) :=
  propLogic30 _ _ fact215 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1004 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic30 _ _ fact216 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1005 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic30 _ _ fact220 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1006 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2067 : Nonempty (sp18) := condition230
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact1007 : ¬(Finite (sp6)) :=
  propLogic30 _ _ fact223 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1008 : ¬(Countable (sp6)) :=
  propLogic30 _ _ fact224 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1009 : FirstCountableTopology (sp6) :=
  propLogic32 _ _ fact225 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1010 : SecondCountableTopology (sp6) :=
  propLogic32 _ _ fact226 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1011 : BaireSpace (sp6) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1012 : T0Space (sp6) :=
  propLogic32 _ _ fact228 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1013 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic39 _ _ _ Shared03.fact845 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1014 : ¬(T1Space (sp12)) :=
  propLogic40 _ _ _ Shared02.fact753 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1015 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic40 _ _ _ Shared02.fact739 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1016 : ¬(T2Space (sp12)) :=
  propLogic40 _ _ _ Shared02.fact755 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1017 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic40 _ _ _ Shared02.fact733 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1018 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic40 _ _ _ Shared02.fact756 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1019 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic40 _ _ _ Shared02.fact746 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1020 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic39 _ _ _ Shared03.fact814 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1021 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic40 _ _ _ Shared02.fact742 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1022 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic39 _ _ _ Shared03.fact818 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1023 : TopologyByExample.CSpace (sp12) :=
  propLogic42 _ _ _ Shared03.fact821 Shared02.fact714 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1024 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic42 _ _ _ Shared03.fact834 Shared02.fact726 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1025 : CompactSpace (sp12) :=
  propLogic42 _ _ _ Shared03.fact831 Shared02.fact719 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1026 : LocallyCompactSpace (sp12) :=
  propLogic42 _ _ _ Shared03.fact822 Shared02.fact740 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1027 : ¬(PrespectralSpace (sp12)) :=
  propLogic39 _ _ _ Shared03.fact817 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1028 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic40 _ _ _ Shared02.fact716 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1029 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic40 _ _ _ fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1030 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic40 _ _ _ Shared02.fact764 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1031 : ¬(Finite (sp12)) :=
  propLogic40 _ _ _ fact222 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1032 : ¬(Countable (sp12)) :=
  propLogic39 _ _ _ Shared03.fact813 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1033 : FirstCountableTopology (sp12) :=
  propLogic42 _ _ _ Shared03.fact838 Shared02.fact736 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1034 : SecondCountableTopology (sp12) :=
  propLogic42 _ _ _ Shared03.fact812 Shared02.fact744 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1035 : BaireSpace (sp12) :=
  propLogic42 _ _ _ Shared03.fact943 Shared02.fact712 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1036 : T0Space (sp12) :=
  propLogic42 _ _ _ Shared03.fact811 Shared02.fact751 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp44)))
private theorem fact1037 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic30 _ _ fact278 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1038 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2133 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1039 : Nonempty (sp33) := by
  have h2134 : Nonempty TopologyByExample.NatTopScottSpace := condition1038
  let : Nonempty TopologyByExample.NatTopScottSpace := h2134
  have h2132 : Nonempty (sp33) := inferInstance
  exact h2132
private theorem fact1040 : ¬(T1Space (sp10)) :=
  have _h2135 : Nonempty (sp33) := condition1039
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1041 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2138 : Nonempty (sp33) := condition1039
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1042 : ¬(T2Space (sp10)) :=
  have _h2141 : Nonempty (sp33) := condition1039
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1043 : TopologyByExample.DSpace (sp10) :=
  propLogic32 _ _ fact282 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1044 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic30 _ _ fact283 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1045 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic30 _ _ fact284 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1046 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic29 _ _ fact285 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1047 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic36 _ _ _ fact286 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1048 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic30 _ _ fact287 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1049 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic30 _ _ fact288 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1050 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic32 _ _ fact289 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1051 : CompactSpace (sp10) :=
  propLogic32 _ _ fact290 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1052 : LocallyCompactSpace (sp10) :=
  propLogic32 _ _ fact291 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1053 : PrespectralSpace (sp10) :=
  propLogic32 _ _ fact292 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1054 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic30 _ _ fact293 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1055 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic30 _ _ fact294 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1056 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2170 : Nonempty (sp33) := condition1039
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1057 : ¬(Finite (sp10)) :=
  propLogic30 _ _ fact296 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1058 : ¬(Countable (sp10)) :=
  propLogic30 _ _ fact297 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1059 : FirstCountableTopology (sp10) :=
  propLogic32 _ _ fact298 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1060 : SecondCountableTopology (sp10) :=
  propLogic32 _ _ fact299 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1061 : BaireSpace (sp10) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1062 : T0Space (sp10) :=
  propLogic32 _ _ fact301 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1063 : TopologyByExample.TDSpace (sp36) :=
  propLogic32 _ _ Shared01.fact589 («conditional_rule.closed-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1064 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h2189 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h2189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1065 : Nonempty (sp59) := by
  have h2188 : Nonempty (CofiniteTopology ℕ) := condition580
  let : Nonempty (CofiniteTopology ℕ) := h2188
  have h2190 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1064
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2190
  have h2187 : Nonempty (sp59) := inferInstance
  exact h2187
private theorem fact1066 : ¬(T1Space (sp36)) :=
  have _h2191 : Nonempty (sp59) := condition1065
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact1067 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h2194 : Nonempty (sp59) := condition1065
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact1068 : ¬(T2Space (sp36)) :=
  have _h2197 : Nonempty (sp59) := condition1065
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact1069 : TopologyByExample.DSpace (sp36) :=
  propLogic32 _ _ Shared01.fact563 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact1070 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic30 _ _ Shared01.fact596 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact1071 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic30 _ _ Shared01.fact586 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact1072 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic29 _ _ Shared01.fact542 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact1073 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic36 _ _ _ Shared01.fact580 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact1074 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic30 _ _ Shared01.fact546 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact1075 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic30 _ _ Shared01.fact555 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact1076 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic32 _ _ Shared00.fact818 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact1077 : CompactSpace (sp36) :=
  propLogic32 _ _ Shared00.fact813 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact1078 : LocallyCompactSpace (sp36) :=
  propLogic32 _ _ Shared00.fact830 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact1079 : PrespectralSpace (sp36) :=
  propLogic32 _ _ Shared00.fact815 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact1080 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic30 _ _ Shared01.fact557 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact1081 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic30 _ _ Shared01.fact577 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact1082 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h2226 : Nonempty (sp59) := condition1065
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1083 : ¬(Finite (sp36)) :=
  propLogic30 _ _ Shared01.fact566 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact1084 : ¬(Countable (sp36)) :=
  propLogic30 _ _ Shared01.fact560 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact1085 : FirstCountableTopology (sp36) :=
  propLogic32 _ _ Shared01.fact572 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact1086 : SecondCountableTopology (sp36) :=
  propLogic32 _ _ Shared01.fact582 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact1087 : BaireSpace (sp36) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact1088 : T0Space (sp36) :=
  propLogic32 _ _ Shared01.fact592 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact1089 : ¬(T1Space (sp50)) :=
  have _h2241 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1064
  have _h2242 : Nonempty TopologyByExample.NatTopScottSpace := condition1038
  propLogic38 _ _ _ Shared02.fact369 («conditional_rule.product-t1» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1090 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h2245 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1064
  have _h2246 : Nonempty TopologyByExample.NatTopScottSpace := condition1038
  propLogic58 _ _ _ Shared03.fact568 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1091 : ¬(T2Space (sp50)) :=
  have _h2249 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1064
  have _h2250 : Nonempty TopologyByExample.NatTopScottSpace := condition1038
  propLogic27 _ _ _ Shared03.fact589 («conditional_rule.product-t2» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1092 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h2253 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1064
  have _h2254 : Nonempty TopologyByExample.NatTopScottSpace := condition1038
  propLogic27 _ _ _ Shared03.fact571 («conditional_rule.product-noetherian» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1093 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h2257 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1064
  have _h2258 : Nonempty TopologyByExample.NatTopScottSpace := condition1038
  propLogic27 _ _ _ Shared03.fact529 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1094 : ¬(Finite (sp50)) :=
  have _h2261 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1064
  have _h2262 : Nonempty TopologyByExample.NatTopScottSpace := condition1038
  propLogic27 _ _ _ Shared03.fact562 («conditional_rule.product-finite» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1095 : ¬(Countable (sp50)) :=
  have _h2265 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1064
  have _h2266 : Nonempty TopologyByExample.NatTopScottSpace := condition1038
  propLogic27 _ _ _ Shared03.fact558 («conditional_rule.product-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1096 : SecondCountableTopology (sp50) :=
  propLogic12 _ _ _ Shared03.fact565 Shared03.fact1056 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1097 : TopologyByExample.TDSpace (sp56) :=
  propLogic32 _ _ Shared03.fact583 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1098 : ¬(T1Space (sp56)) :=
  have _h2273 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1064
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1099 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2276 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1064
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1100 : ¬(T2Space (sp56)) :=
  have _h2279 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1064
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1101 : TopologyByExample.DSpace (sp56) :=
  propLogic32 _ _ Shared03.fact651 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1102 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic32 _ _ Shared03.fact542 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1103 : TopologyByExample.SoberSpace (sp56) :=
  propLogic32 _ _ Shared03.fact541 («conditional_rule.open-extension-sober» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1104 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic30 _ _ Shared03.fact531 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1105 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic30 _ _ Shared03.fact573 («conditional_rule.open-extension-scott» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1106 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic30 _ _ Shared03.fact536 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1107 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic30 _ _ Shared03.fact535 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1108 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic32 _ _ Shared03.fact556 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1109 : CompactSpace (sp56) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1110 : LocallyCompactSpace (sp56) :=
  propLogic32 _ _ Shared03.fact540 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1111 : PrespectralSpace (sp56) :=
  propLogic32 _ _ Shared03.fact539 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1112 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic30 _ _ Shared03.fact545 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1113 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic30 _ _ Shared03.fact571 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1114 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2308 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1064
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1115 : ¬(Finite (sp56)) :=
  propLogic30 _ _ Shared03.fact562 («conditional_rule.open-extension-finite» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1116 : ¬(Countable (sp56)) :=
  propLogic30 _ _ Shared03.fact558 («conditional_rule.open-extension-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1117 : FirstCountableTopology (sp56) :=
  propLogic32 _ _ Shared03.fact566 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1118 : SecondCountableTopology (sp56) :=
  propLogic32 _ _ Shared03.fact565 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1119 : BaireSpace (sp56) :=
  propLogic32 _ _ Shared02.fact36 («conditional_rule.open-extension-baire» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1120 : T0Space (sp56) :=
  propLogic32 _ _ Shared03.fact585 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1121 : TopologyByExample.CoherentSpace Circle :=
  propLogic0 _ _ Shared02.fact1394 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle)))
private theorem fact1122 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
private theorem fact1123 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic34 _ _ _ Shared03.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1124 : ¬(T1Space (sp35)) :=
  propLogic34 _ _ _ Shared02.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1125 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic34 _ _ _ Shared02.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1126 : ¬(T2Space (sp35)) :=
  propLogic34 _ _ _ Shared02.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1127 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact1182 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1128 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact1198 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1129 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact1195 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1130 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic34 _ _ _ Shared03.fact1199 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1131 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact1192 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1132 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact1159 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1133 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact1165 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1134 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic31 _ _ _ Shared03.fact517 Shared03.fact1179 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1135 : ¬(CompactSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact1173 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1136 : LocallyCompactSpace (sp35) :=
  propLogic31 _ _ _ Shared03.fact516 Shared03.fact1188 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1137 : PrespectralSpace (sp35) :=
  propLogic31 _ _ _ Shared03.fact513 Shared03.fact1177 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1138 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic31 _ _ _ Shared02.fact362 Shared03.fact1169 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1139 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact1190 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1140 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic34 _ _ _ Shared02.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1141 : ¬(Finite (sp35)) :=
  propLogic34 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1142 : ¬(Countable (sp35)) :=
  propLogic28 _ _ _ Shared03.fact1181 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1143 : FirstCountableTopology (sp35) :=
  propLogic31 _ _ _ Shared03.fact1057 Shared03.fact1186 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1144 : SecondCountableTopology (sp35) :=
  propLogic31 _ _ _ Shared03.fact1056 Shared03.fact1194 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1145 : BaireSpace (sp35) :=
  propLogic31 _ _ _ Shared02.fact361 Shared03.fact1163 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1146 : T0Space (sp35) :=
  propLogic31 _ _ _ Shared03.fact526 Shared03.fact1197 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact1147 : TopologyByExample.TDSpace (sp64) :=
  propLogic31 _ _ _ Shared03.fact10 Shared03.fact429 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1148 : ¬(T1Space (sp64)) :=
  propLogic28 _ _ _ Shared03.fact430 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1149 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact423 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1150 : ¬(T2Space (sp64)) :=
  propLogic28 _ _ _ Shared03.fact431 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1151 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact420 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1152 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact427 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1153 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact428 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1154 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic34 _ _ _ Shared03.fact5 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1155 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic34 _ _ _ Shared03.fact42 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1156 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic34 _ _ _ Shared03.fact12 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1157 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic34 _ _ _ Shared03.fact11 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1158 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic31 _ _ _ Shared03.fact29 Shared03.fact418 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1159 : CompactSpace (sp64) :=
  propLogic31 _ _ _ Shared03.fact21 Shared03.fact415 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1160 : LocallyCompactSpace (sp64) :=
  propLogic31 _ _ _ Shared03.fact27 Shared03.fact417 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1161 : PrespectralSpace (sp64) :=
  propLogic31 _ _ _ Shared03.fact28 Shared03.fact416 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1162 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic31 _ _ _ Shared03.fact18 Shared03.fact414 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1163 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic34 _ _ _ Shared03.fact41 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1164 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact433 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1165 : ¬(Finite (sp64)) :=
  propLogic34 _ _ _ Shared03.fact32 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1166 : ¬(Countable (sp64)) :=
  propLogic34 _ _ _ Shared03.fact30 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1167 : FirstCountableTopology (sp64) :=
  propLogic31 _ _ _ Shared03.fact36 Shared03.fact422 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1168 : SecondCountableTopology (sp64) :=
  propLogic31 _ _ _ Shared03.fact40 Shared03.fact425 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1169 : BaireSpace (sp64) :=
  propLogic31 _ _ _ Shared03.fact15 Shared03.fact411 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1170 : T0Space (sp64) :=
  propLogic31 _ _ _ Shared03.fact39 Shared03.fact426 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1171 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic28 _ _ _ Shared03.fact524 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1172 : ¬(T1Space (sp65)) :=
  propLogic28 _ _ _ Shared02.fact369 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1173 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic28 _ _ _ Shared02.fact367 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1174 : ¬(T2Space (sp65)) :=
  propLogic28 _ _ _ Shared02.fact370 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1175 : TopologyByExample.DSpace (sp65) :=
  propLogic31 _ _ _ Shared03.fact31 Shared03.fact1047 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1176 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic31 _ _ _ Shared03.fact47 Shared02.fact360 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1177 : TopologyByExample.SoberSpace (sp65) :=
  propLogic31 _ _ _ Shared03.fact44 Shared02.fact359 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1178 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic34 _ _ _ Shared03.fact5 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1179 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic34 _ _ _ Shared03.fact42 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1180 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic34 _ _ _ Shared03.fact12 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1181 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic34 _ _ _ Shared03.fact11 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1182 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic31 _ _ _ Shared03.fact29 Shared03.fact517 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1183 : CompactSpace (sp65) :=
  propLogic31 _ _ _ Shared03.fact21 Shared03.fact510 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1184 : LocallyCompactSpace (sp65) :=
  propLogic31 _ _ _ Shared03.fact27 Shared03.fact516 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1185 : PrespectralSpace (sp65) :=
  propLogic31 _ _ _ Shared03.fact28 Shared03.fact513 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1186 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic31 _ _ _ Shared03.fact18 Shared02.fact362 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1187 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic34 _ _ _ Shared03.fact41 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1188 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic28 _ _ _ Shared02.fact372 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1189 : ¬(Finite (sp65)) :=
  propLogic34 _ _ _ Shared03.fact32 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1190 : ¬(Countable (sp65)) :=
  propLogic34 _ _ _ Shared03.fact30 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1191 : FirstCountableTopology (sp65) :=
  propLogic31 _ _ _ Shared03.fact36 Shared03.fact1057 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1192 : SecondCountableTopology (sp65) :=
  propLogic31 _ _ _ Shared03.fact40 Shared03.fact1056 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1193 : BaireSpace (sp65) :=
  propLogic31 _ _ _ Shared03.fact15 Shared02.fact361 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1194 : T0Space (sp65) :=
  propLogic31 _ _ _ Shared03.fact39 Shared03.fact526 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1195 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic39 _ _ _ Shared03.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1196 : ¬(T1Space (sp3)) :=
  propLogic39 _ _ _ Shared02.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1197 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic39 _ _ _ Shared02.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1198 : ¬(T2Space (sp3)) :=
  propLogic39 _ _ _ Shared02.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1199 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic40 _ _ _ Shared02.fact733 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1200 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic40 _ _ _ fact1199 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1201 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic40 _ _ _ Shared02.fact756 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1202 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic40 _ _ _ fact1201 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1203 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic40 _ _ _ Shared02.fact746 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1204 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic40 _ _ _ fact1203 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1205 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic39 _ _ _ Shared03.fact1199 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1206 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic40 _ _ _ Shared02.fact742 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1207 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic40 _ _ _ fact1206 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1208 : TopologyByExample.BSpace (sp19) :=
  propLogic42 _ _ _ Shared03.fact1087 Shared02.fact703 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1209 : TopologyByExample.BSpace (sp3) :=
  propLogic42 _ _ _ Shared03.fact512 fact1208 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1210 : TopologyByExample.CSpace (sp19) :=
  propLogic42 _ _ _ Shared03.fact1107 Shared02.fact714 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1211 : TopologyByExample.CSpace (sp3) :=
  propLogic42 _ _ _ Shared03.fact515 fact1210 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1212 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic42 _ _ _ Shared03.fact1091 Shared02.fact726 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1213 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic42 _ _ _ Shared03.fact517 fact1212 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1214 : ¬(CompactSpace (sp19)) :=
  propLogic39 _ _ _ Shared03.fact1084 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1215 : ¬(CompactSpace (sp3)) :=
  propLogic40 _ _ _ fact1214 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1216 : LocallyCompactSpace (sp19) :=
  propLogic42 _ _ _ Shared03.fact1090 Shared02.fact740 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1217 : LocallyCompactSpace (sp3) :=
  propLogic42 _ _ _ Shared03.fact516 fact1216 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1218 : PrespectralSpace (sp19) :=
  propLogic42 _ _ _ Shared03.fact1088 Shared02.fact722 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1219 : PrespectralSpace (sp3) :=
  propLogic42 _ _ _ Shared03.fact513 fact1218 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1220 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic40 _ _ _ Shared02.fact716 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1221 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic40 _ _ _ fact1220 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1222 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic39 _ _ _ Shared03.fact1105 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1223 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic40 _ _ _ fact1222 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1224 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic39 _ _ _ Shared02.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1225 : ¬(Finite (sp3)) :=
  propLogic39 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1226 : Countable (sp19) :=
  propLogic42 _ _ _ Shared03.fact1112 Shared02.fact731 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1227 : Countable (sp3) :=
  propLogic42 _ _ _ Shared03.fact519 fact1226 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1228 : FirstCountableTopology (sp19) :=
  propLogic42 _ _ _ Shared03.fact1096 Shared02.fact736 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1229 : FirstCountableTopology (sp3) :=
  propLogic42 _ _ _ Shared03.fact1057 fact1228 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1230 : SecondCountableTopology (sp19) :=
  propLogic42 _ _ _ Shared03.fact1113 Shared02.fact744 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1231 : SecondCountableTopology (sp3) :=
  propLogic42 _ _ _ Shared03.fact1056 fact1230 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1232 : BaireSpace (sp19) :=
  propLogic42 _ _ _ Shared02.fact835 Shared02.fact712 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1233 : BaireSpace (sp3) :=
  propLogic42 _ _ _ Shared02.fact361 fact1232 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1234 : T0Space (sp19) :=
  propLogic42 _ _ _ Shared03.fact1117 Shared02.fact751 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1235 : T0Space (sp3) :=
  propLogic42 _ _ _ Shared03.fact526 fact1234 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1236 : TopologyByExample.TDSpace (sp19) :=
  propLogic42 _ _ _ Shared02.fact873 Shared02.fact750 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1237 : ¬(T1Space (sp19)) :=
  propLogic39 _ _ _ Shared03.fact1122 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1238 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic39 _ _ _ Shared03.fact1102 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1239 : ¬(T2Space (sp19)) :=
  propLogic39 _ _ _ Shared03.fact1127 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1240 : AlexandrovDiscrete (sp19) :=
  propLogic42 _ _ _ Shared03.fact1086 fact411 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1241 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic39 _ _ _ Shared03.fact1101 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1242 : ¬(Finite (sp19)) :=
  propLogic39 _ _ _ Shared03.fact1094 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1243 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic39 _ _ _ Shared03.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1244 : ¬(T1Space (sp16)) :=
  propLogic39 _ _ _ Shared02.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1245 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic39 _ _ _ Shared02.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1246 : ¬(T2Space (sp16)) :=
  propLogic39 _ _ _ Shared02.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1247 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic40 _ _ _ Shared02.fact733 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1248 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic40 _ _ _ Shared02.fact756 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1249 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic40 _ _ _ Shared02.fact746 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1250 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic39 _ _ _ Shared03.fact1199 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1251 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic40 _ _ _ Shared02.fact742 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1252 : TopologyByExample.BSpace (sp16) :=
  propLogic42 _ _ _ Shared03.fact512 Shared02.fact703 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1253 : TopologyByExample.CSpace (sp16) :=
  propLogic42 _ _ _ Shared03.fact515 Shared02.fact714 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1254 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic42 _ _ _ Shared03.fact517 Shared02.fact726 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1255 : CompactSpace (sp16) :=
  propLogic42 _ _ _ Shared03.fact510 Shared02.fact719 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1256 : LocallyCompactSpace (sp16) :=
  propLogic42 _ _ _ Shared03.fact516 Shared02.fact740 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1257 : PrespectralSpace (sp16) :=
  propLogic42 _ _ _ Shared03.fact513 Shared02.fact722 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1258 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic40 _ _ _ Shared02.fact716 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1259 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic40 _ _ _ fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1260 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic39 _ _ _ Shared02.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1261 : ¬(Finite (sp16)) :=
  propLogic39 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1262 : Countable (sp16) :=
  propLogic42 _ _ _ Shared03.fact519 Shared02.fact731 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1263 : FirstCountableTopology (sp16) :=
  propLogic42 _ _ _ Shared03.fact1057 Shared02.fact736 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1264 : SecondCountableTopology (sp16) :=
  propLogic42 _ _ _ Shared03.fact1056 Shared02.fact744 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1265 : BaireSpace (sp16) :=
  propLogic42 _ _ _ Shared02.fact361 Shared02.fact712 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1266 : T0Space (sp16) :=
  propLogic42 _ _ _ Shared03.fact526 Shared02.fact751 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1267 : TopologyByExample.TDSpace (sp34) :=
  propLogic32 _ _ fact484 («conditional_rule.closed-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1268 : Nonempty (sp58) := by
  have h2616 : Nonempty (CofiniteTopology ℕ) := condition580
  let : Nonempty (CofiniteTopology ℕ) := h2616
  have h2615 : Nonempty (sp58) := inferInstance
  exact h2615
private theorem fact1269 : ¬(T1Space (sp34)) :=
  have _h2617 : Nonempty (sp58) := condition1268
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1270 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h2620 : Nonempty (sp58) := condition1268
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1271 : ¬(T2Space (sp34)) :=
  have _h2623 : Nonempty (sp58) := condition1268
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1272 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic30 _ _ fact488 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1273 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic30 _ _ fact489 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1274 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic30 _ _ fact490 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1275 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic29 _ _ fact491 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1276 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic36 _ _ _ fact492 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1277 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic30 _ _ fact493 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1278 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic30 _ _ fact494 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1279 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic32 _ _ fact495 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1280 : CompactSpace (sp34) :=
  propLogic32 _ _ fact496 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1281 : LocallyCompactSpace (sp34) :=
  propLogic32 _ _ fact497 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1282 : PrespectralSpace (sp34) :=
  propLogic32 _ _ fact498 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1283 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic32 _ _ fact499 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1284 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic30 _ _ fact500 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1285 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h2652 : Nonempty (sp58) := condition1268
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1286 : ¬(Finite (sp34)) :=
  propLogic30 _ _ fact502 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1287 : Countable (sp34) :=
  propLogic32 _ _ fact503 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1288 : FirstCountableTopology (sp34) :=
  propLogic32 _ _ fact504 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1289 : SecondCountableTopology (sp34) :=
  propLogic32 _ _ fact505 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1290 : BaireSpace (sp34) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1291 : T0Space (sp34) :=
  propLogic32 _ _ fact507 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1292 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic34 _ _ _ Shared03.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1293 : ¬(T1Space (sp49)) :=
  propLogic28 _ _ _ Shared03.fact218 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1294 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact214 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1295 : ¬(T2Space (sp49)) :=
  propLogic28 _ _ _ Shared03.fact219 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1296 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact209 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1297 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact213 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1298 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact216 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1299 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic34 _ _ _ Shared03.fact1199 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1300 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact215 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1301 : TopologyByExample.BSpace (sp49) :=
  propLogic31 _ _ _ Shared03.fact512 Shared03.fact192 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1302 : TopologyByExample.CSpace (sp49) :=
  propLogic31 _ _ _ Shared03.fact515 Shared03.fact194 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1303 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic31 _ _ _ Shared03.fact517 Shared03.fact205 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1304 : CompactSpace (sp49) :=
  propLogic31 _ _ _ Shared03.fact510 Shared03.fact196 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1305 : LocallyCompactSpace (sp49) :=
  propLogic31 _ _ _ Shared03.fact516 Shared03.fact204 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1306 : PrespectralSpace (sp49) :=
  propLogic31 _ _ _ Shared03.fact513 Shared03.fact197 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1307 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic31 _ _ _ Shared02.fact362 Shared03.fact195 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1308 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact200 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1309 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact220 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1310 : ¬(Finite (sp49)) :=
  propLogic28 _ _ _ Shared03.fact211 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1311 : Countable (sp49) :=
  propLogic31 _ _ _ Shared03.fact519 Shared03.fact208 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1312 : FirstCountableTopology (sp49) :=
  propLogic31 _ _ _ Shared03.fact1057 Shared03.fact212 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1313 : SecondCountableTopology (sp49) :=
  propLogic31 _ _ _ Shared03.fact1056 Shared03.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1314 : BaireSpace (sp49) :=
  propLogic31 _ _ _ Shared02.fact361 Shared03.fact193 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1315 : T0Space (sp49) :=
  propLogic31 _ _ _ Shared03.fact526 Shared03.fact206 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp68)))
private theorem fact1316 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic30 _ _ fact556 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1317 : Nonempty (sp39) := by
  have h2718 : Nonempty TopologyByExample.NatTopScottSpace := condition1038
  let : Nonempty TopologyByExample.NatTopScottSpace := h2718
  have h2717 : Nonempty (sp39) := inferInstance
  exact h2717
private theorem fact1318 : ¬(T1Space (sp17)) :=
  have _h2719 : Nonempty (sp39) := condition1317
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1319 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2722 : Nonempty (sp39) := condition1317
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1320 : ¬(T2Space (sp17)) :=
  have _h2725 : Nonempty (sp39) := condition1317
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1321 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic30 _ _ fact560 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1322 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic30 _ _ fact561 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1323 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic30 _ _ fact562 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1324 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic29 _ _ fact563 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1325 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic36 _ _ _ fact564 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1326 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic30 _ _ fact565 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1327 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic30 _ _ fact566 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1328 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic32 _ _ fact567 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1329 : CompactSpace (sp17) :=
  propLogic32 _ _ fact568 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1330 : LocallyCompactSpace (sp17) :=
  propLogic32 _ _ fact569 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1331 : PrespectralSpace (sp17) :=
  propLogic32 _ _ fact570 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1332 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic32 _ _ fact571 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1333 : TopologicalSpace.NoetherianSpace (sp17) :=
  propLogic32 _ _ fact572 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1334 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2754 : Nonempty (sp39) := condition1317
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1335 : ¬(Finite (sp17)) :=
  propLogic30 _ _ fact574 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1336 : Countable (sp17) :=
  propLogic32 _ _ fact575 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1337 : FirstCountableTopology (sp17) :=
  propLogic32 _ _ fact576 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1338 : SecondCountableTopology (sp17) :=
  propLogic32 _ _ fact577 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1339 : BaireSpace (sp17) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1340 : T0Space (sp17) :=
  propLogic32 _ _ fact579 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1341 : TopologyByExample.TDSpace (sp45) :=
  propLogic32 _ _ Shared01.fact786 («conditional_rule.closed-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1342 : Nonempty (sp61) := by
  have h2772 : Nonempty (CofiniteTopology ℕ) := condition580
  let : Nonempty (CofiniteTopology ℕ) := h2772
  have h2773 : Nonempty TopologyByExample.NatUpperSpace := condition581
  let : Nonempty TopologyByExample.NatUpperSpace := h2773
  have h2771 : Nonempty (sp61) := inferInstance
  exact h2771
private theorem fact1343 : ¬(T1Space (sp45)) :=
  have _h2774 : Nonempty (sp61) := condition1342
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1344 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h2777 : Nonempty (sp61) := condition1342
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1345 : ¬(T2Space (sp45)) :=
  have _h2780 : Nonempty (sp61) := condition1342
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1346 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic30 _ _ Shared01.fact779 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1347 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic30 _ _ Shared01.fact788 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1348 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic30 _ _ Shared01.fact785 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1349 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic29 _ _ Shared01.fact769 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1350 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic36 _ _ _ Shared01.fact782 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1351 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic30 _ _ Shared01.fact770 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1352 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic30 _ _ Shared01.fact772 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1353 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic32 _ _ Shared01.fact777 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1354 : CompactSpace (sp45) :=
  propLogic32 _ _ Shared01.fact775 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1355 : LocallyCompactSpace (sp45) :=
  propLogic32 _ _ Shared01.fact781 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1356 : PrespectralSpace (sp45) :=
  propLogic32 _ _ Shared01.fact776 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1357 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic32 _ _ Shared01.fact774 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1358 : TopologicalSpace.NoetherianSpace (sp45) :=
  propLogic32 _ _ Shared01.fact773 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1359 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2809 : Nonempty (sp61) := condition1342
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1360 : ¬(Finite (sp45)) :=
  propLogic30 _ _ fact586 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1361 : Countable (sp45) :=
  propLogic32 _ _ Shared01.fact778 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1362 : FirstCountableTopology (sp45) :=
  propLogic32 _ _ Shared01.fact780 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1363 : SecondCountableTopology (sp45) :=
  propLogic32 _ _ Shared01.fact784 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1364 : BaireSpace (sp45) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1365 : T0Space (sp45) :=
  propLogic32 _ _ Shared01.fact787 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1366 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic30 _ _ Shared03.fact1073 («conditional_rule.closed-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1367 : Nonempty (sp60) := by
  have h2827 : Nonempty (CofiniteTopology ℕ) := condition580
  let : Nonempty (CofiniteTopology ℕ) := h2827
  have h2828 : Nonempty TopologyByExample.NatTopScottSpace := condition1038
  let : Nonempty TopologyByExample.NatTopScottSpace := h2828
  have h2826 : Nonempty (sp60) := inferInstance
  exact h2826
private theorem fact1368 : ¬(T1Space (sp41)) :=
  have _h2829 : Nonempty (sp60) := condition1367
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp60)))
private theorem fact1369 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h2832 : Nonempty (sp60) := condition1367
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp60)))
private theorem fact1370 : ¬(T2Space (sp41)) :=
  have _h2835 : Nonempty (sp60) := condition1367
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp60)))
private theorem fact1371 : TopologyByExample.DSpace (sp41) :=
  propLogic32 _ _ Shared03.fact1048 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1372 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic30 _ _ Shared03.fact1079 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1373 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic30 _ _ Shared03.fact1071 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1374 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic29 _ _ Shared01.fact724 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1375 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic36 _ _ _ Shared01.fact756 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1376 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic30 _ _ Shared01.fact727 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1377 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic30 _ _ Shared01.fact729 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1378 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic32 _ _ Shared03.fact1041 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1379 : CompactSpace (sp41) :=
  propLogic32 _ _ Shared03.fact1024 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1380 : LocallyCompactSpace (sp41) :=
  propLogic32 _ _ Shared03.fact1060 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1381 : PrespectralSpace (sp41) :=
  propLogic32 _ _ Shared01.fact738 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1382 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic32 _ _ Shared03.fact1020 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1383 : TopologicalSpace.NoetherianSpace (sp41) :=
  propLogic32 _ _ Shared03.fact1019 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1384 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h2864 : Nonempty (sp60) := condition1367
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact1385 : ¬(Finite (sp41)) :=
  propLogic30 _ _ Shared01.fact748 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1386 : Countable (sp41) :=
  propLogic32 _ _ Shared01.fact742 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1387 : FirstCountableTopology (sp41) :=
  propLogic32 _ _ Shared03.fact1058 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1388 : SecondCountableTopology (sp41) :=
  propLogic32 _ _ Shared02.fact1136 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1389 : BaireSpace (sp41) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1390 : T0Space (sp41) :=
  propLogic32 _ _ Shared03.fact1077 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1391 : TopologyByExample.TDSpace (sp63) :=
  propLogic32 _ _ Shared03.fact1310 («conditional_rule.closed-extension-t-d» (X := (CofiniteTopology ℕ)))
private theorem fact1392 : ¬(T1Space (sp63)) :=
  have _h2881 : Nonempty (CofiniteTopology ℕ) := condition580
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (CofiniteTopology ℕ)))
private theorem fact1393 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2884 : Nonempty (CofiniteTopology ℕ) := condition580
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
private theorem fact1394 : ¬(T2Space (sp63)) :=
  have _h2887 : Nonempty (CofiniteTopology ℕ) := condition580
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (CofiniteTopology ℕ)))
private theorem fact1395 : TopologyByExample.DSpace (sp63) :=
  propLogic32 _ _ Shared03.fact1046 («conditional_rule.closed-extension-d-space» (X := (CofiniteTopology ℕ)))
private theorem fact1396 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic30 _ _ Shared03.fact1068 («conditional_rule.closed-extension-well-filtered» (X := (CofiniteTopology ℕ)))
private theorem fact1397 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic30 _ _ Shared03.fact1069 («conditional_rule.closed-extension-sober» (X := (CofiniteTopology ℕ)))
private theorem fact1398 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic29 _ _ Shared03.fact1257 («conditional_rule.closed-extension-alexandrov-reflection» (X := (CofiniteTopology ℕ)))
private theorem fact1399 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic36 _ _ _ Shared03.fact1311 («conditional_rule.closed-extension-scott» (X := (CofiniteTopology ℕ)))
private theorem fact1400 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic30 _ _ Shared03.fact1260 («conditional_rule.closed-extension-b-space» (X := (CofiniteTopology ℕ)))
private theorem fact1401 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic30 _ _ Shared03.fact1259 («conditional_rule.closed-extension-c-space» (X := (CofiniteTopology ℕ)))
private theorem fact1402 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic32 _ _ Shared03.fact1040 («conditional_rule.closed-extension-core-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1403 : CompactSpace (sp63) :=
  propLogic32 _ _ Shared03.fact1023 («conditional_rule.closed-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1404 : LocallyCompactSpace (sp63) :=
  propLogic32 _ _ Shared03.fact1039 («conditional_rule.closed-extension-locally-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1405 : PrespectralSpace (sp63) :=
  propLogic32 _ _ Shared03.fact1038 («conditional_rule.closed-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
private theorem fact1406 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic32 _ _ Shared03.fact1268 («conditional_rule.closed-extension-coherent» (X := (CofiniteTopology ℕ)))
private theorem fact1407 : TopologicalSpace.NoetherianSpace (sp63) :=
  propLogic32 _ _ Shared03.fact1018 («conditional_rule.closed-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact1408 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2916 : Nonempty (CofiniteTopology ℕ) := condition580
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
private theorem fact1409 : ¬(Finite (sp63)) :=
  propLogic30 _ _ Shared03.fact1299 («conditional_rule.closed-extension-finite» (X := (CofiniteTopology ℕ)))
private theorem fact1410 : Countable (sp63) :=
  propLogic32 _ _ Shared02.fact229 («conditional_rule.closed-extension-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1411 : FirstCountableTopology (sp63) :=
  propLogic32 _ _ Shared03.fact1055 («conditional_rule.closed-extension-first-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1412 : SecondCountableTopology (sp63) :=
  propLogic32 _ _ Shared03.fact1054 («conditional_rule.closed-extension-second-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1413 : BaireSpace (sp63) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (CofiniteTopology ℕ)))
private theorem fact1414 : T0Space (sp63) :=
  propLogic32 _ _ Shared03.fact1076 («conditional_rule.closed-extension-t0» (X := (CofiniteTopology ℕ)))
-- 00000000000111110001000: sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared02.fact1042, fact0, fact1, fact2, Shared02.fact1028, Shared02.fact1045, Shared02.fact1040, Shared02.fact1013, Shared02.fact1037, Shared02.fact1015, Shared02.fact1017, Shared02.fact1025, Shared02.fact1023, Shared02.fact1035, fact3, Shared02.fact1021, Shared02.fact1036, fact4, Shared02.fact1031, Shared02.fact1027, Shared02.fact1033, Shared02.fact1039, fact5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (587776 : Nat).testBit i.val) :=
  Core.mk_realises 587776 (dec_false Shared02.fact1042) (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false Shared02.fact1028) (dec_false Shared02.fact1045) (dec_false Shared02.fact1040) (dec_false Shared02.fact1013) (dec_false Shared02.fact1037) (dec_false Shared02.fact1015) (dec_false Shared02.fact1017) (dec_true Shared02.fact1025) (dec_true Shared02.fact1023) (dec_true Shared02.fact1035) (dec_true fact3) (dec_true Shared02.fact1021) (dec_false Shared02.fact1036) (dec_false fact4) (dec_false Shared02.fact1031) (dec_true Shared02.fact1027) (dec_false Shared02.fact1033) (dec_false Shared02.fact1039) (dec_false fact5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587776 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared02.fact1044, realises200⟩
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
theorem witness319 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact706, Shared01.fact709, Shared01.fact697, Shared01.fact711, Shared01.fact687, Shared01.fact712, Shared01.fact703, Shared01.fact661, Shared01.fact699, Shared01.fact664, Shared01.fact670, Shared01.fact682, Shared01.fact676, Shared01.fact698, Shared01.fact679, Shared01.fact673, Shared01.fact672, Shared01.fact719, Shared01.fact690, Shared01.fact685, Shared01.fact693, Shared01.fact701, Shared01.fact667⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises319 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1179265 : Nat).testBit i.val) :=
  Core.mk_realises 1179265 (dec_true Shared01.fact706) (dec_false Shared01.fact709) (dec_false Shared01.fact697) (dec_false Shared01.fact711) (dec_false Shared01.fact687) (dec_false Shared01.fact712) (dec_false Shared01.fact703) (dec_true Shared01.fact661) (dec_false Shared01.fact699) (dec_true Shared01.fact664) (dec_true Shared01.fact670) (dec_true Shared01.fact682) (dec_true Shared01.fact676) (dec_true Shared01.fact698) (dec_true Shared01.fact679) (dec_true Shared01.fact673) (dec_true Shared01.fact672) (dec_false Shared01.fact719) (dec_false Shared01.fact690) (dec_false Shared01.fact685) (dec_true Shared01.fact693) (dec_false Shared01.fact701) (dec_false Shared01.fact667)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow319 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179265 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact707, realises319⟩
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
theorem witness364 : (TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact692, Shared02.fact695, Shared02.fact682, Shared02.fact696, Shared02.fact678, Shared02.fact697, Shared02.fact690, Shared02.fact667, Shared02.fact685, Shared02.fact668, Shared02.fact671, Shared02.fact676, Shared02.fact673, Shared02.fact683, Shared02.fact675, Shared02.fact672, Shared02.fact684, Shared02.fact698, Shared02.fact679, Shared02.fact677, Shared02.fact681, Shared02.fact687, Shared02.fact670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises364 : Core.studyRow ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3176449 : Nat).testBit i.val) :=
  Core.mk_realises 3176449 (dec_true Shared02.fact692) (dec_false Shared02.fact695) (dec_false Shared02.fact682) (dec_false Shared02.fact696) (dec_false Shared02.fact678) (dec_false Shared02.fact697) (dec_false Shared02.fact690) (dec_false Shared02.fact667) (dec_false Shared02.fact685) (dec_false Shared02.fact668) (dec_false Shared02.fact671) (dec_true Shared02.fact676) (dec_true Shared02.fact673) (dec_true Shared02.fact683) (dec_true Shared02.fact675) (dec_false Shared02.fact672) (dec_false Shared02.fact684) (dec_false Shared02.fact698) (dec_false Shared02.fact679) (dec_false Shared02.fact677) (dec_true Shared02.fact681) (dec_true Shared02.fact687) (dec_false Shared02.fact670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow364 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176449 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact693, realises364⟩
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
theorem witness366 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨Shared01.fact590, Shared01.fact594, Shared01.fact575, Shared01.fact595, Shared01.fact564, Shared01.fact597, Shared01.fact587, Shared01.fact543, Shared01.fact581, Shared01.fact547, Shared01.fact556, fact302, fact303, fact304, fact305, Shared01.fact558, Shared01.fact578, Shared01.fact598, Shared01.fact567, Shared01.fact561, Shared01.fact573, Shared01.fact583, Shared01.fact554⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises366 : Core.studyRow (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3176465 : Nat).testBit i.val) :=
  Core.mk_realises 3176465 (dec_true Shared01.fact590) (dec_false Shared01.fact594) (dec_false Shared01.fact575) (dec_false Shared01.fact595) (dec_true Shared01.fact564) (dec_false Shared01.fact597) (dec_false Shared01.fact587) (dec_false Shared01.fact543) (dec_false Shared01.fact581) (dec_false Shared01.fact547) (dec_false Shared01.fact556) (dec_true fact302) (dec_true fact303) (dec_true fact304) (dec_true fact305) (dec_false Shared01.fact558) (dec_false Shared01.fact578) (dec_false Shared01.fact598) (dec_false Shared01.fact567) (dec_false Shared01.fact561) (dec_true Shared01.fact573) (dec_true Shared01.fact583) (dec_false Shared01.fact554)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow366 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176465 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared01.fact593, realises366⟩
-- 11001000000111100000110: product(cofinite-naturals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness367 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared01.fact589, Shared00.fact841, Shared00.fact829, Shared00.fact843, Shared01.fact563, Shared01.fact596, Shared01.fact586, Shared01.fact542, Shared01.fact580, Shared01.fact546, Shared01.fact555, Shared00.fact818, Shared00.fact813, Shared00.fact830, Shared00.fact815, Shared01.fact557, Shared01.fact577, Shared00.fact845, Shared01.fact566, Shared01.fact560, Shared01.fact572, Shared01.fact582, Shared01.fact553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises367 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3176467 : Nat).testBit i.val) :=
  Core.mk_realises 3176467 (dec_true Shared01.fact589) (dec_true Shared00.fact841) (dec_false Shared00.fact829) (dec_false Shared00.fact843) (dec_true Shared01.fact563) (dec_false Shared01.fact596) (dec_false Shared01.fact586) (dec_false Shared01.fact542) (dec_false Shared01.fact580) (dec_false Shared01.fact546) (dec_false Shared01.fact555) (dec_true Shared00.fact818) (dec_true Shared00.fact813) (dec_true Shared00.fact830) (dec_true Shared00.fact815) (dec_false Shared01.fact557) (dec_false Shared01.fact577) (dec_false Shared00.fact845) (dec_false Shared01.fact566) (dec_false Shared01.fact560) (dec_true Shared01.fact572) (dec_true Shared01.fact582) (dec_false Shared01.fact553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow367 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176467 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared01.fact592, realises367⟩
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
theorem witness451 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact403, fact455, fact456, fact457, Shared02.fact1223, Shared02.fact1230, Shared02.fact1228, fact412, Shared02.fact1226, Shared02.fact1216, Shared02.fact1218, Shared02.fact1222, Shared02.fact1220, Shared02.fact1225, Shared02.fact1221, Shared02.fact1219, fact446, fact458, fact459, fact397, Shared02.fact1224, Shared02.fact1227, Shared02.fact1217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises451 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3702401 : Nat).testBit i.val) :=
  Core.mk_realises 3702401 (dec_true fact403) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false Shared02.fact1223) (dec_false Shared02.fact1230) (dec_false Shared02.fact1228) (dec_true fact412) (dec_false Shared02.fact1226) (dec_true Shared02.fact1216) (dec_true Shared02.fact1218) (dec_true Shared02.fact1222) (dec_true Shared02.fact1220) (dec_true Shared02.fact1225) (dec_true Shared02.fact1221) (dec_false Shared02.fact1219) (dec_false fact446) (dec_false fact458) (dec_false fact459) (dec_true fact397) (dec_true Shared02.fact1224) (dec_true Shared02.fact1227) (dec_false Shared02.fact1217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow451 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702401 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, Shared02.fact1229, realises451⟩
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
-- 00000000000111111001110: sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness488 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises488 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  Core.mk_realises 3799040 (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_true fact567) (dec_true fact568) (dec_true fact569) (dec_true fact570) (dec_true fact571) (dec_true fact572) (dec_false fact573) (dec_false fact574) (dec_true fact575) (dec_true fact576) (dec_true fact577) (dec_false fact578)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow488 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact579, realises488⟩
-- 10000000000111111001110: product(cofinite-naturals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness489 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact786, fact582, fact583, fact584, Shared01.fact779, Shared01.fact788, Shared01.fact785, Shared01.fact769, Shared01.fact782, Shared01.fact770, Shared01.fact772, Shared01.fact777, Shared01.fact775, Shared01.fact781, Shared01.fact776, Shared01.fact774, Shared01.fact773, fact585, fact586, Shared01.fact778, Shared01.fact780, Shared01.fact784, Shared01.fact771⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises489 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  Core.mk_realises 3799041 (dec_true Shared01.fact786) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false Shared01.fact779) (dec_false Shared01.fact788) (dec_false Shared01.fact785) (dec_false Shared01.fact769) (dec_false Shared01.fact782) (dec_false Shared01.fact770) (dec_false Shared01.fact772) (dec_true Shared01.fact777) (dec_true Shared01.fact775) (dec_true Shared01.fact781) (dec_true Shared01.fact776) (dec_true Shared01.fact774) (dec_true Shared01.fact773) (dec_false fact585) (dec_false fact586) (dec_true Shared01.fact778) (dec_true Shared01.fact780) (dec_true Shared01.fact784) (dec_false Shared01.fact771)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow489 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact787, realises489⟩
-- 00001000000111111001110: product(cofinite-naturals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness490 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared03.fact1073, Shared01.fact762, Shared01.fact753, Shared01.fact764, Shared03.fact1048, Shared03.fact1079, Shared03.fact1071, Shared01.fact724, Shared01.fact756, Shared01.fact727, Shared01.fact729, Shared03.fact1041, Shared03.fact1024, Shared03.fact1060, Shared01.fact738, Shared03.fact1020, Shared03.fact1019, Shared01.fact768, Shared01.fact748, Shared01.fact742, Shared03.fact1058, Shared02.fact1136, Shared02.fact1118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises490 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  Core.mk_realises 3799056 (dec_false Shared03.fact1073) (dec_false Shared01.fact762) (dec_false Shared01.fact753) (dec_false Shared01.fact764) (dec_true Shared03.fact1048) (dec_false Shared03.fact1079) (dec_false Shared03.fact1071) (dec_false Shared01.fact724) (dec_false Shared01.fact756) (dec_false Shared01.fact727) (dec_false Shared01.fact729) (dec_true Shared03.fact1041) (dec_true Shared03.fact1024) (dec_true Shared03.fact1060) (dec_true Shared01.fact738) (dec_true Shared03.fact1020) (dec_true Shared03.fact1019) (dec_false Shared01.fact768) (dec_false Shared01.fact748) (dec_true Shared01.fact742) (dec_true Shared03.fact1058) (dec_true Shared02.fact1136) (dec_false Shared02.fact1118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow490 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared03.fact1077, realises490⟩
-- 10001000000111111001110: open-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness491 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := ⟨Shared00.fact611, Shared00.fact614, Shared00.fact604, Shared00.fact615, Shared00.fact596, Shared00.fact616, Shared00.fact610, Shared00.fact572, Shared00.fact608, Shared00.fact579, Shared00.fact586, Shared00.fact594, fact587, Shared00.fact605, Shared00.fact591, Shared00.fact589, fact588, Shared00.fact617, Shared00.fact600, Shared00.fact595, Shared00.fact603, Shared00.fact609, Shared00.fact585⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises491 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  Core.mk_realises 3799057 (dec_true Shared00.fact611) (dec_false Shared00.fact614) (dec_false Shared00.fact604) (dec_false Shared00.fact615) (dec_true Shared00.fact596) (dec_false Shared00.fact616) (dec_false Shared00.fact610) (dec_false Shared00.fact572) (dec_false Shared00.fact608) (dec_false Shared00.fact579) (dec_false Shared00.fact586) (dec_true Shared00.fact594) (dec_true fact587) (dec_true Shared00.fact605) (dec_true Shared00.fact591) (dec_true Shared00.fact589) (dec_true fact588) (dec_false Shared00.fact617) (dec_false Shared00.fact600) (dec_true Shared00.fact595) (dec_true Shared00.fact603) (dec_true Shared00.fact609) (dec_false Shared00.fact585)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow491 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℕ)), inferInstance, Shared00.fact613, realises491⟩
-- 11001000000111111001110: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness492 : (TopologyByExample.TDSpace (CofiniteTopology ℕ)) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℕ))) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ)) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (LocallyCompactSpace (CofiniteTopology ℕ)) ∧ (PrespectralSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℕ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) ∧ (Countable (CofiniteTopology ℕ)) ∧ (FirstCountableTopology (CofiniteTopology ℕ)) ∧ (SecondCountableTopology (CofiniteTopology ℕ)) ∧ (¬(BaireSpace (CofiniteTopology ℕ))) := ⟨Shared03.fact1310, Shared03.fact1045, Shared02.fact252, Shared02.fact256, Shared03.fact1046, Shared03.fact1068, Shared03.fact1069, Shared03.fact1257, Shared03.fact1311, Shared03.fact1260, Shared03.fact1259, Shared03.fact1040, Shared03.fact1023, Shared03.fact1039, Shared03.fact1038, Shared03.fact1268, Shared03.fact1018, Shared02.fact258, Shared03.fact1299, Shared02.fact229, Shared03.fact1055, Shared03.fact1054, Shared02.fact233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises492 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  Core.mk_realises 3799059 (dec_true Shared03.fact1310) (dec_true Shared03.fact1045) (dec_false Shared02.fact252) (dec_false Shared02.fact256) (dec_true Shared03.fact1046) (dec_false Shared03.fact1068) (dec_false Shared03.fact1069) (dec_false Shared03.fact1257) (dec_false Shared03.fact1311) (dec_false Shared03.fact1260) (dec_false Shared03.fact1259) (dec_true Shared03.fact1040) (dec_true Shared03.fact1023) (dec_true Shared03.fact1039) (dec_true Shared03.fact1038) (dec_true Shared03.fact1268) (dec_true Shared03.fact1018) (dec_false Shared02.fact258) (dec_false Shared03.fact1299) (dec_true Shared02.fact229) (dec_true Shared03.fact1055) (dec_true Shared03.fact1054) (dec_false Shared02.fact233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow492 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, Shared03.fact1076, realises492⟩
-- 00001100000000000000001: sum(cocountable-reals, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness504 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) := ⟨fact589, fact590, fact591, fact594, fact597, fact601, fact602, fact606, fact609, fact612, fact613, fact616, fact619, fact622, fact624, fact625, fact627, fact630, fact631, fact634, fact638, fact640, fact642⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises504 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  Core.mk_realises 4194352 (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact594) (dec_true fact597) (dec_true fact601) (dec_false fact602) (dec_false fact606) (dec_false fact609) (dec_false fact612) (dec_false fact613) (dec_false fact616) (dec_false fact619) (dec_false fact622) (dec_false fact624) (dec_false fact625) (dec_false fact627) (dec_false fact630) (dec_false fact631) (dec_false fact634) (dec_false fact638) (dec_false fact640) (dec_true fact642)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow504 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact643, realises504⟩
-- 10001100000000000000001: closed-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness505 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact645, fact648, fact649, fact650, fact652, fact654, fact656, fact658, fact660, fact662, fact664, fact666, fact668, fact670, fact672, fact674, fact676, fact677, fact679, fact681, fact683, fact685, fact686⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises505 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  Core.mk_realises 4194353 (dec_true fact645) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact652) (dec_true fact654) (dec_false fact656) (dec_false fact658) (dec_false fact660) (dec_false fact662) (dec_false fact664) (dec_false fact666) (dec_false fact668) (dec_false fact670) (dec_false fact672) (dec_false fact674) (dec_false fact676) (dec_false fact677) (dec_false fact679) (dec_false fact681) (dec_false fact683) (dec_false fact685) (dec_true fact686)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow505 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact688, realises505⟩
-- 11001100000000000000001: sum(telophase, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness506 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact644, fact689, fact690, fact691, fact651, fact653, fact655, fact657, fact659, fact661, fact663, fact665, fact667, fact669, fact671, fact673, fact675, fact692, fact678, fact680, fact682, fact684, fact693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises506 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  Core.mk_realises 4194355 (dec_true fact644) (dec_true fact689) (dec_false fact690) (dec_false fact691) (dec_true fact651) (dec_true fact653) (dec_false fact655) (dec_false fact657) (dec_false fact659) (dec_false fact661) (dec_false fact663) (dec_false fact665) (dec_false fact667) (dec_false fact669) (dec_false fact671) (dec_false fact673) (dec_false fact675) (dec_false fact692) (dec_false fact678) (dec_false fact680) (dec_false fact682) (dec_false fact684) (dec_true fact693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow506 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact687, realises506⟩
-- 00001100000010000000001: open-extension(sum(cocountable-reals, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness518 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact694, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises518 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  Core.mk_realises 4198448 (dec_false fact694) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_true fact700) (dec_true fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_true fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow518 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact719, realises518⟩
-- 10001100000010000000001: open-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness519 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises519 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  Core.mk_realises 4198449 (dec_true fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_true fact724) (dec_true fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_true fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_true fact742)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow519 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact743, realises519⟩
-- 00001100000000010000001: sum(spec-reals, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness583 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises583 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  Core.mk_realises 4227120 (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_true fact748) (dec_true fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_true fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_true fact767)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow583 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact768, realises583⟩
-- 10001100000000010000001: closed-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness584 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises584 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  Core.mk_realises 4227121 (dec_true fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_true fact773) (dec_true fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_true fact791)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow584 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact792, realises584⟩
-- 11001100000000010000001: sum(opc-arens-fort, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness585 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises585 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  Core.mk_realises 4227123 (dec_true fact793) (dec_true fact794) (dec_false fact795) (dec_false fact796) (dec_true fact797) (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_true fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_true fact815)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow585 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact816, realises585⟩
-- 11101100000000010000001: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness586 : (TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Countable (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (BaireSpace (TopologyByExample.CocountableTopology ℝ)) := ⟨fact607, fact595, fact599, fact593, fact596, fact600, fact592, fact605, fact608, fact611, fact610, fact615, fact618, fact621, fact623, fact759, fact626, fact629, fact617, fact633, fact637, fact639, fact641⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises586 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  Core.mk_realises 4227127 (dec_true fact607) (dec_true fact595) (dec_true fact599) (dec_false fact593) (dec_true fact596) (dec_true fact600) (dec_false fact592) (dec_false fact605) (dec_false fact608) (dec_false fact611) (dec_false fact610) (dec_false fact615) (dec_false fact618) (dec_false fact621) (dec_false fact623) (dec_true fact759) (dec_false fact626) (dec_false fact629) (dec_false fact617) (dec_false fact633) (dec_false fact637) (dec_false fact639) (dec_true fact641)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow586 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact614, realises586⟩
-- 00001100000010010000001: open-extension(sum(spec-reals, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness600 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact817, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises600 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  Core.mk_realises 4231216 (dec_false fact817) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_true fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_true fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow600 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact842, realises600⟩
-- 10001100000010010000001: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness601 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises601 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  Core.mk_realises 4231217 (dec_true fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact847) (dec_true fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_true fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow601 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact866, realises601⟩
-- 00000000000111110001001: closed-extension(sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness732 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared00.fact226, Shared00.fact233, Shared00.fact205, Shared00.fact234, Shared00.fact195, Shared00.fact236, Shared00.fact222, Shared00.fact149, Shared00.fact214, Shared00.fact154, Shared00.fact158, Shared00.fact184, Shared00.fact171, Shared00.fact208, fact867, Shared00.fact165, Shared00.fact211, Shared00.fact237, Shared00.fact199, Shared00.fact192, Shared00.fact202, Shared00.fact218, Shared00.fact155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises732 : Core.studyRow (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4782080 : Nat).testBit i.val) :=
  Core.mk_realises 4782080 (dec_false Shared00.fact226) (dec_false Shared00.fact233) (dec_false Shared00.fact205) (dec_false Shared00.fact234) (dec_false Shared00.fact195) (dec_false Shared00.fact236) (dec_false Shared00.fact222) (dec_false Shared00.fact149) (dec_false Shared00.fact214) (dec_false Shared00.fact154) (dec_false Shared00.fact158) (dec_true Shared00.fact184) (dec_true Shared00.fact171) (dec_true Shared00.fact208) (dec_true fact867) (dec_true Shared00.fact165) (dec_false Shared00.fact211) (dec_false Shared00.fact237) (dec_false Shared00.fact199) (dec_true Shared00.fact192) (dec_false Shared00.fact202) (dec_false Shared00.fact218) (dec_true Shared00.fact155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow732 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, Shared00.fact232, realises732⟩
-- 10000000000111110001001: closed-extension(sum(closed-ray-bounded-rationals, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness733 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact868, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises733 : Core.studyRow (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4782081 : Nat).testBit i.val) :=
  Core.mk_realises 4782081 (dec_true fact868) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880) (dec_true fact881) (dec_true fact882) (dec_true fact883) (dec_true fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow733 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782081 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact892, realises733⟩
-- 00000000001101000000101: closed-extension(sum(real-scott, product(closed-ray-omega-one, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness765 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises765 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (5254144 : Nat).testBit i.val) :=
  Core.mk_realises 5254144 (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_true fact903) (dec_true fact904) (dec_false fact905) (dec_true fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_false fact914) (dec_true fact915)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow765 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact916, realises765⟩
-- 00000000000111100000101: sum(nat-top-scott, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness795 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises795 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5273600 : Nat).testBit i.val) :=
  Core.mk_realises 5273600 (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_true fact928) (dec_true fact929) (dec_true fact930) (dec_true fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_false fact938) (dec_true fact939)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow795 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact940, realises795⟩
-- 10000000000111100000101: product(closed-ray-omega-one, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness796 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared03.fact584, Shared03.fact588, Shared03.fact569, Shared03.fact590, Shared03.fact561, Shared03.fact591, Shared03.fact581, Shared03.fact534, Shared03.fact574, Shared03.fact537, Shared03.fact544, Shared03.fact557, Shared03.fact549, Shared03.fact570, Shared03.fact552, Shared03.fact546, Shared03.fact572, Shared03.fact592, Shared03.fact563, Shared03.fact559, Shared03.fact567, Shared03.fact577, Shared03.fact543⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises796 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273601 : Nat).testBit i.val) :=
  Core.mk_realises 5273601 (dec_true Shared03.fact584) (dec_false Shared03.fact588) (dec_false Shared03.fact569) (dec_false Shared03.fact590) (dec_false Shared03.fact561) (dec_false Shared03.fact591) (dec_false Shared03.fact581) (dec_false Shared03.fact534) (dec_false Shared03.fact574) (dec_false Shared03.fact537) (dec_false Shared03.fact544) (dec_true Shared03.fact557) (dec_true Shared03.fact549) (dec_true Shared03.fact570) (dec_true Shared03.fact552) (dec_false Shared03.fact546) (dec_false Shared03.fact572) (dec_false Shared03.fact592) (dec_false Shared03.fact563) (dec_false Shared03.fact559) (dec_true Shared03.fact567) (dec_false Shared03.fact577) (dec_true Shared03.fact543)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow796 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273601 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared03.fact586, realises796⟩
-- 00000000011111100000101: sum(nat-top-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness804 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises804 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5275136 : Nat).testBit i.val) :=
  Core.mk_realises 5275136 (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_true fact950) (dec_true fact951) (dec_true fact952) (dec_true fact953) (dec_true fact954) (dec_true fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_true fact961) (dec_false fact962) (dec_true fact963)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow804 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact964, realises804⟩
-- 10000001011111100000101: product(closed-ray-omega-one, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness805 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared02.fact785, Shared02.fact787, Shared02.fact778, Shared02.fact788, Shared02.fact775, Shared02.fact789, Shared02.fact784, Shared02.fact765, Shared02.fact782, Shared02.fact766, Shared02.fact769, Shared02.fact773, Shared02.fact771, Shared02.fact779, Shared02.fact772, Shared02.fact770, Shared02.fact781, Shared02.fact790, Shared02.fact776, Shared02.fact774, Shared02.fact777, Shared02.fact783, Shared02.fact768⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises805 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275265 : Nat).testBit i.val) :=
  Core.mk_realises 5275265 (dec_true Shared02.fact785) (dec_false Shared02.fact787) (dec_false Shared02.fact778) (dec_false Shared02.fact788) (dec_false Shared02.fact775) (dec_false Shared02.fact789) (dec_false Shared02.fact784) (dec_true Shared02.fact765) (dec_false Shared02.fact782) (dec_true Shared02.fact766) (dec_true Shared02.fact769) (dec_true Shared02.fact773) (dec_true Shared02.fact771) (dec_true Shared02.fact779) (dec_true Shared02.fact772) (dec_false Shared02.fact770) (dec_false Shared02.fact781) (dec_false Shared02.fact790) (dec_false Shared02.fact776) (dec_false Shared02.fact774) (dec_true Shared02.fact777) (dec_false Shared02.fact783) (dec_true Shared02.fact768)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow805 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275265 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared02.fact786, realises805⟩
-- 00000000001101010000101: closed-extension(sum(real-scott, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness834 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises834 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5286912 : Nat).testBit i.val) :=
  Core.mk_realises 5286912 (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_true fact975) (dec_true fact976) (dec_false fact977) (dec_true fact978) (dec_false fact979) (dec_true fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_true fact985) (dec_false fact986) (dec_true fact987)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow834 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact988, realises834⟩
-- 00000000011111111000101: product(closed-ray-omega-one, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness880 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared00.fact756, Shared00.fact759, Shared00.fact749, Shared00.fact761, Shared00.fact738, Shared00.fact762, Shared00.fact755, Shared00.fact712, Shared00.fact751, Shared00.fact715, Shared00.fact722, Shared00.fact733, Shared00.fact727, Shared00.fact750, Shared00.fact730, Shared00.fact725, Shared00.fact724, Shared00.fact769, Shared00.fact741, Shared00.fact736, Shared00.fact745, Shared00.fact753, Shared00.fact720⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises880 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5373440 : Nat).testBit i.val) :=
  Core.mk_realises 5373440 (dec_false Shared00.fact756) (dec_false Shared00.fact759) (dec_false Shared00.fact749) (dec_false Shared00.fact761) (dec_false Shared00.fact738) (dec_false Shared00.fact762) (dec_false Shared00.fact755) (dec_false Shared00.fact712) (dec_false Shared00.fact751) (dec_true Shared00.fact715) (dec_true Shared00.fact722) (dec_true Shared00.fact733) (dec_true Shared00.fact727) (dec_true Shared00.fact750) (dec_true Shared00.fact730) (dec_true Shared00.fact725) (dec_true Shared00.fact724) (dec_false Shared00.fact769) (dec_false Shared00.fact741) (dec_false Shared00.fact736) (dec_true Shared00.fact745) (dec_false Shared00.fact753) (dec_true Shared00.fact720)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow880 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373440 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared00.fact757, realises880⟩
-- 10000001011111111000101: closed-ray-omega-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness881 : (TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoherentSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := ⟨Shared03.fact582, Shared03.fact587, Shared03.fact614, Shared03.fact623, Shared03.fact560, Shared03.fact579, Shared03.fact580, Shared03.fact553, Shared03.fact610, Shared02.fact190, Shared02.fact192, Shared03.fact555, Shared03.fact547, Shared03.fact554, Shared03.fact551, Shared02.fact194, Shared03.fact550, Shared03.fact631, Shared03.fact611, Shared03.fact607, Shared03.fact564, Shared03.fact576, Shared03.fact538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises881 : Core.studyRow (Topology.WithUpperSet TopologyByExample.OmegaOne) = (fun i ↦ (5373569 : Nat).testBit i.val) :=
  Core.mk_realises 5373569 (dec_true Shared03.fact582) (dec_false Shared03.fact587) (dec_false Shared03.fact614) (dec_false Shared03.fact623) (dec_false Shared03.fact560) (dec_false Shared03.fact579) (dec_false Shared03.fact580) (dec_true Shared03.fact553) (dec_false Shared03.fact610) (dec_true Shared02.fact190) (dec_true Shared02.fact192) (dec_true Shared03.fact555) (dec_true Shared03.fact547) (dec_true Shared03.fact554) (dec_true Shared03.fact551) (dec_true Shared02.fact194) (dec_true Shared03.fact550) (dec_false Shared03.fact631) (dec_false Shared03.fact611) (dec_false Shared03.fact607) (dec_true Shared03.fact564) (dec_false Shared03.fact576) (dec_true Shared03.fact538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow881 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373569 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpperSet TopologyByExample.OmegaOne), inferInstance, Shared03.fact578, realises881⟩
-- 00000000001101000000111: closed-extension(sum(real-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness912 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises912 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7351296 : Nat).testBit i.val) :=
  Core.mk_realises 7351296 (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_true fact999) (dec_true fact1000) (dec_false fact1001) (dec_true fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_true fact1009) (dec_true fact1010) (dec_true fact1011)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow912 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1012, realises912⟩
-- 00000000001111000000111: sum(unit-interval-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness924 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises924 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7355392 : Nat).testBit i.val) :=
  Core.mk_realises 7355392 (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_true fact1023) (dec_true fact1024) (dec_true fact1025) (dec_true fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033) (dec_true fact1034) (dec_true fact1035)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow924 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1036, realises924⟩
-- 00001000000111100000111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness941 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1037, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises941 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7370768 : Nat).testBit i.val) :=
  Core.mk_realises 7370768 (dec_false fact1037) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_true fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_true fact1050) (dec_true fact1051) (dec_true fact1052) (dec_true fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_true fact1059) (dec_true fact1060) (dec_true fact1061)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow941 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370768 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1062, realises941⟩
-- 10001000000111100000111: closed-extension(product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness942 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1063, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises942 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7370769 : Nat).testBit i.val) :=
  Core.mk_realises 7370769 (dec_true fact1063) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_true fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_true fact1076) (dec_true fact1077) (dec_true fact1078) (dec_true fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_true fact1085) (dec_true fact1086) (dec_true fact1087)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow942 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370769 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1088, realises942⟩
-- 00001110000111100000111: product(cantor-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness943 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared02.fact664, fact1089, fact1090, fact1091, Shared02.fact659, Shared02.fact666, Shared02.fact663, Shared02.fact651, Shared02.fact662, Shared02.fact652, Shared02.fact654, Shared02.fact658, Shared02.fact656, Shared02.fact661, Shared02.fact657, Shared02.fact655, fact1092, fact1093, fact1094, fact1095, Shared02.fact660, fact1096, Shared02.fact653⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises943 : Core.studyRow ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7370864 : Nat).testBit i.val) :=
  Core.mk_realises 7370864 (dec_false Shared02.fact664) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_true Shared02.fact659) (dec_true Shared02.fact666) (dec_true Shared02.fact663) (dec_false Shared02.fact651) (dec_false Shared02.fact662) (dec_false Shared02.fact652) (dec_false Shared02.fact654) (dec_true Shared02.fact658) (dec_true Shared02.fact656) (dec_true Shared02.fact661) (dec_true Shared02.fact657) (dec_false Shared02.fact655) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_true Shared02.fact660) (dec_true fact1096) (dec_true Shared02.fact653)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow943 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared02.fact665, realises943⟩
-- 10001110000111100000111: open-extension(cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness944 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises944 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7370865 : Nat).testBit i.val) :=
  Core.mk_realises 7370865 (dec_true fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_true fact1101) (dec_true fact1102) (dec_true fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108) (dec_true fact1109) (dec_true fact1110) (dec_true fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_true fact1117) (dec_true fact1118) (dec_true fact1119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow944 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370865 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1120, realises944⟩
-- 11001110000111100000111: cantor-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness945 : (TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (T1Space TopologyByExample.CantorTwoOriginsSpace) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(T2Space TopologyByExample.CantorTwoOriginsSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (CompactSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (PrespectralSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(Finite TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(Countable TopologyByExample.CantorTwoOriginsSpace)) ∧ (FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace) ∧ (SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace) ∧ (BaireSpace TopologyByExample.CantorTwoOriginsSpace) := ⟨Shared03.fact583, Shared03.fact528, Shared03.fact568, Shared03.fact589, Shared03.fact651, Shared03.fact542, Shared03.fact541, Shared03.fact531, Shared03.fact573, Shared03.fact536, Shared03.fact535, Shared03.fact556, Shared03.fact548, Shared03.fact540, Shared03.fact539, Shared03.fact545, Shared03.fact571, Shared03.fact529, Shared03.fact562, Shared03.fact558, Shared03.fact566, Shared03.fact565, Shared02.fact36⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises945 : Core.studyRow (TopologyByExample.CantorTwoOriginsSpace) = (fun i ↦ (7370867 : Nat).testBit i.val) :=
  Core.mk_realises 7370867 (dec_true Shared03.fact583) (dec_true Shared03.fact528) (dec_false Shared03.fact568) (dec_false Shared03.fact589) (dec_true Shared03.fact651) (dec_true Shared03.fact542) (dec_true Shared03.fact541) (dec_false Shared03.fact531) (dec_false Shared03.fact573) (dec_false Shared03.fact536) (dec_false Shared03.fact535) (dec_true Shared03.fact556) (dec_true Shared03.fact548) (dec_true Shared03.fact540) (dec_true Shared03.fact539) (dec_false Shared03.fact545) (dec_false Shared03.fact571) (dec_false Shared03.fact529) (dec_false Shared03.fact562) (dec_false Shared03.fact558) (dec_true Shared03.fact566) (dec_true Shared03.fact565) (dec_true Shared02.fact36)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow945 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370867 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorTwoOriginsSpace), inferInstance, Shared03.fact585, realises945⟩
-- 11111110000111010000111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness984 : (TopologyByExample.TDSpace Circle) ∧ (T1Space Circle) ∧ (TopologyByExample.KCSpace Circle) ∧ (T2Space Circle) ∧ (TopologyByExample.DSpace Circle) ∧ (TopologyByExample.WellFilteredSpace Circle) ∧ (TopologyByExample.SoberSpace Circle) ∧ (¬(AlexandrovDiscrete Circle)) ∧ (¬(TopologyByExample.ScottTopologySpace Circle)) ∧ (¬(TopologyByExample.BSpace Circle)) ∧ (¬(TopologyByExample.CSpace Circle)) ∧ (TopologyByExample.CoreCompactSpace Circle) ∧ (CompactSpace Circle) ∧ (LocallyCompactSpace Circle) ∧ (¬(PrespectralSpace Circle)) ∧ (TopologyByExample.CoherentSpace Circle) ∧ (¬(TopologicalSpace.NoetherianSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(Finite Circle)) ∧ (¬(Countable Circle)) ∧ (FirstCountableTopology Circle) ∧ (SecondCountableTopology Circle) ∧ (BaireSpace Circle) := ⟨Shared02.fact1412, Shared02.fact1407, Shared02.fact1394, Shared02.fact1393, Shared02.fact1408, Shared02.fact1395, Shared02.fact1410, Shared01.fact5, Shared01.fact27, Shared01.fact10, Shared01.fact15, Shared01.fact18, Shared02.fact1386, Shared02.fact1392, Shared01.fact9, fact1121, Shared01.fact26, Shared01.fact8, fact1122, Shared02.fact1405, Shared01.fact22, Shared01.fact25, Shared02.fact1390⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises984 : Core.studyRow (Circle) = (fun i ↦ (7387263 : Nat).testBit i.val) :=
  Core.mk_realises 7387263 (dec_true Shared02.fact1412) (dec_true Shared02.fact1407) (dec_true Shared02.fact1394) (dec_true Shared02.fact1393) (dec_true Shared02.fact1408) (dec_true Shared02.fact1395) (dec_true Shared02.fact1410) (dec_false Shared01.fact5) (dec_false Shared01.fact27) (dec_false Shared01.fact10) (dec_false Shared01.fact15) (dec_true Shared01.fact18) (dec_true Shared02.fact1386) (dec_true Shared02.fact1392) (dec_false Shared01.fact9) (dec_true fact1121) (dec_false Shared01.fact26) (dec_false Shared01.fact8) (dec_false fact1122) (dec_false Shared02.fact1405) (dec_true Shared01.fact22) (dec_true Shared01.fact25) (dec_true Shared02.fact1390)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow984 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387263 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, Shared02.fact1415, realises984⟩
-- 00000000000101110000111: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness990 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) := ⟨fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises990 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (7399424 : Nat).testBit i.val) :=
  Core.mk_realises 7399424 (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134) (dec_false fact1135) (dec_true fact1136) (dec_true fact1137) (dec_true fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_true fact1143) (dec_true fact1144) (dec_true fact1145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow990 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))), inferInstance, fact1146, realises990⟩
-- 10000000000111110000111: sum(cantor-set, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1002 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1002 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7403521 : Nat).testBit i.val) :=
  Core.mk_realises 7403521 (dec_true fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_true fact1158) (dec_true fact1159) (dec_true fact1160) (dec_true fact1161) (dec_true fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167) (dec_true fact1168) (dec_true fact1169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1002 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403521 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1170, realises1002⟩
-- 00001110000111110000111: sum(cantor-set, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1005 : (¬(TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1005 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7403632 : Nat).testBit i.val) :=
  Core.mk_realises 7403632 (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_true fact1175) (dec_true fact1176) (dec_true fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_true fact1182) (dec_true fact1183) (dec_true fact1184) (dec_true fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191) (dec_true fact1192) (dec_true fact1193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1005 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403632 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1194, realises1005⟩
-- 00000000011101100001111: sum(nat-top-scott, sum(khalimsky-line, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1037 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1195, fact1196, fact1197, fact1198, fact1200, fact1202, fact1204, fact1205, fact1207, fact1209, fact1211, fact1213, fact1215, fact1217, fact1219, fact1221, fact1223, fact1224, fact1225, fact1227, fact1229, fact1231, fact1233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1037 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7892480 : Nat).testBit i.val) :=
  Core.mk_realises 7892480 (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1200) (dec_false fact1202) (dec_false fact1204) (dec_false fact1205) (dec_false fact1207) (dec_true fact1209) (dec_true fact1211) (dec_true fact1213) (dec_false fact1215) (dec_true fact1217) (dec_true fact1219) (dec_false fact1221) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1227) (dec_true fact1229) (dec_true fact1231) (dec_true fact1233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1037 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1235, realises1037⟩
-- 10000001011101100001111: sum(khalimsky-line, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1038 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1236, fact1237, fact1238, fact1239, fact1199, fact1201, fact1203, fact1240, fact1206, fact1208, fact1210, fact1212, fact1214, fact1216, fact1218, fact1220, fact1222, fact1241, fact1242, fact1226, fact1228, fact1230, fact1232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1038 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892609 : Nat).testBit i.val) :=
  Core.mk_realises 7892609 (dec_true fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1199) (dec_false fact1201) (dec_false fact1203) (dec_true fact1240) (dec_false fact1206) (dec_true fact1208) (dec_true fact1210) (dec_true fact1212) (dec_false fact1214) (dec_true fact1216) (dec_true fact1218) (dec_false fact1220) (dec_false fact1222) (dec_false fact1241) (dec_false fact1242) (dec_true fact1226) (dec_true fact1228) (dec_true fact1230) (dec_true fact1232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1038 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1234, realises1038⟩
-- 00000000011111100001111: sum(nat-top-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1052 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1052 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7896576 : Nat).testBit i.val) :=
  Core.mk_realises 7896576 (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_true fact1252) (dec_true fact1253) (dec_true fact1254) (dec_true fact1255) (dec_true fact1256) (dec_true fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_true fact1262) (dec_true fact1263) (dec_true fact1264) (dec_true fact1265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1052 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1266, realises1052⟩
-- 10000001011111100001111: product(closed-ray-bounded-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1053 : (TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared02.fact750, Shared02.fact753, Shared02.fact739, Shared02.fact755, Shared02.fact733, Shared02.fact756, Shared02.fact746, fact411, Shared02.fact742, Shared02.fact703, Shared02.fact714, Shared02.fact726, Shared02.fact719, Shared02.fact740, Shared02.fact722, Shared02.fact716, fact219, Shared02.fact764, fact222, Shared02.fact731, Shared02.fact736, Shared02.fact744, Shared02.fact712⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1053 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7896705 : Nat).testBit i.val) :=
  Core.mk_realises 7896705 (dec_true Shared02.fact750) (dec_false Shared02.fact753) (dec_false Shared02.fact739) (dec_false Shared02.fact755) (dec_false Shared02.fact733) (dec_false Shared02.fact756) (dec_false Shared02.fact746) (dec_true fact411) (dec_false Shared02.fact742) (dec_true Shared02.fact703) (dec_true Shared02.fact714) (dec_true Shared02.fact726) (dec_true Shared02.fact719) (dec_true Shared02.fact740) (dec_true Shared02.fact722) (dec_false Shared02.fact716) (dec_false fact219) (dec_false Shared02.fact764) (dec_false fact222) (dec_true Shared02.fact731) (dec_true Shared02.fact736) (dec_true Shared02.fact744) (dec_true Shared02.fact712)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1053 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896705 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared02.fact751, realises1053⟩
-- 10000000000111110001111: closed-extension(sum(cofinite-naturals, closed-ray-bounded-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1086 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) := ⟨fact1267, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1086 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) = (fun i ↦ (7927809 : Nat).testBit i.val) :=
  Core.mk_realises 7927809 (dec_true fact1267) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_true fact1279) (dec_true fact1280) (dec_true fact1281) (dec_true fact1282) (dec_true fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_true fact1288) (dec_true fact1289) (dec_true fact1290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1086 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927809 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))), inferInstance, fact1291, realises1086⟩
-- 00000000011111110001111: sum(nat-top-scott, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1093 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1093 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7929344 : Nat).testBit i.val) :=
  Core.mk_realises 7929344 (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_true fact1301) (dec_true fact1302) (dec_true fact1303) (dec_true fact1304) (dec_true fact1305) (dec_true fact1306) (dec_true fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_true fact1311) (dec_true fact1312) (dec_true fact1313) (dec_true fact1314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1093 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1315, realises1093⟩
-- 10000001011111110001111: closed-ray-bounded-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1094 : (TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := ⟨Shared03.fact217, Shared03.fact218, Shared03.fact214, Shared03.fact219, Shared03.fact209, Shared03.fact213, Shared03.fact216, Shared03.fact191, Shared03.fact215, Shared03.fact192, Shared03.fact194, Shared03.fact205, Shared03.fact196, Shared03.fact204, Shared03.fact197, Shared03.fact195, Shared03.fact200, Shared03.fact220, Shared03.fact211, Shared03.fact208, Shared03.fact212, Shared03.fact207, Shared03.fact193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1094 : Core.studyRow (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) = (fun i ↦ (7929473 : Nat).testBit i.val) :=
  Core.mk_realises 7929473 (dec_true Shared03.fact217) (dec_false Shared03.fact218) (dec_false Shared03.fact214) (dec_false Shared03.fact219) (dec_false Shared03.fact209) (dec_false Shared03.fact213) (dec_false Shared03.fact216) (dec_true Shared03.fact191) (dec_false Shared03.fact215) (dec_true Shared03.fact192) (dec_true Shared03.fact194) (dec_true Shared03.fact205) (dec_true Shared03.fact196) (dec_true Shared03.fact204) (dec_true Shared03.fact197) (dec_true Shared03.fact195) (dec_false Shared03.fact200) (dec_false Shared03.fact220) (dec_false Shared03.fact211) (dec_true Shared03.fact208) (dec_true Shared03.fact212) (dec_true Shared03.fact207) (dec_true Shared03.fact193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1094 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929473 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)), inferInstance, Shared03.fact206, realises1094⟩
-- 00000000000111111001111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1099 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1316, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1099 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  Core.mk_realises 7993344 (dec_false fact1316) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328) (dec_true fact1329) (dec_true fact1330) (dec_true fact1331) (dec_true fact1332) (dec_true fact1333) (dec_false fact1334) (dec_false fact1335) (dec_true fact1336) (dec_true fact1337) (dec_true fact1338) (dec_true fact1339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1099 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1340, realises1099⟩
-- 10000000000111111001111: closed-extension(product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1100 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1341, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1100 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  Core.mk_realises 7993345 (dec_true fact1341) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_true fact1353) (dec_true fact1354) (dec_true fact1355) (dec_true fact1356) (dec_true fact1357) (dec_true fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1361) (dec_true fact1362) (dec_true fact1363) (dec_true fact1364)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1365, realises1100⟩
-- 00001000000111111001111: closed-extension(product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1101 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1366, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1101 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  Core.mk_realises 7993360 (dec_false fact1366) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_true fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_true fact1378) (dec_true fact1379) (dec_true fact1380) (dec_true fact1381) (dec_true fact1382) (dec_true fact1383) (dec_false fact1384) (dec_false fact1385) (dec_true fact1386) (dec_true fact1387) (dec_true fact1388) (dec_true fact1389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1390, realises1101⟩
-- 10001000000111111001111: closed-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1102 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) := ⟨fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1102 : Core.studyRow (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)) = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  Core.mk_realises 7993361 (dec_true fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_true fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_true fact1402) (dec_true fact1403) (dec_true fact1404) (dec_true fact1405) (dec_true fact1406) (dec_true fact1407) (dec_false fact1408) (dec_false fact1409) (dec_true fact1410) (dec_true fact1411) (dec_true fact1412) (dec_true fact1413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (CofiniteTopology ℕ)), inferInstance, fact1414, realises1102⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
