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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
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
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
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
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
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
private noncomputable abbrev sp0 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp1 := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp7 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp9 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp11 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp13 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp14 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp15 := (TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp16 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp17 := (TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp18 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp19 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp20 := (TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp21 := (TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp22 := (TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp24 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp25 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))
private noncomputable abbrev sp26 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp29 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp30 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))
private noncomputable abbrev sp32 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp33 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp34 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp36 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp37 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp38 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp39 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp40 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp41 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp42 := ((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp43 := (TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp44 := (TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp45 := (TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp46 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp47 := (TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp48 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp49 := (ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp51 := TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp52 := TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp53 := (CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp54 := (CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp55 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp56 := (ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp57 := (TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp58 := (TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp59 := (ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp60 := TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp61 := (ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp62 := Topology.WithUpperSet TopologyByExample.OmegaOne
private noncomputable abbrev sp63 := (ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp64 := (CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))
private noncomputable abbrev sp65 := Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)
private noncomputable abbrev sp66 := (ℕ → Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp67 := (ℕ → Bool) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : T1Space (ℕ → Bool) :=
  propLogic40 _ _ Shared01.fact200 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact1 : TopologyByExample.TDSpace (ℕ → Bool) :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → Bool)))
private theorem fact2 : TopologyByExample.TDSpace (sp56) :=
  propLogic57 _ _ _ fact1 Shared01.fact21 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact3 : T1Space (sp56) :=
  propLogic57 _ _ _ fact0 Shared01.fact12 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact4 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic44 _ _ _ Shared01.fact16 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact5 : ¬(T2Space (sp56)) :=
  propLogic44 _ _ _ Shared01.fact23 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact6 : TopologyByExample.DSpace (ℕ → Bool) :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → Bool)))
private theorem fact7 : TopologyByExample.DSpace (sp56) :=
  propLogic57 _ _ _ fact6 Shared01.fact13 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact8 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic44 _ _ _ Shared01.fact15 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact9 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic44 _ _ _ Shared01.fact20 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact10 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic44 _ _ _ Shared01.fact1 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact11 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic44 _ _ _ Shared01.fact18 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact12 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic44 _ _ _ Shared01.fact3 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact13 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic44 _ _ _ Shared01.fact2 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact14 : RegularSpace (ℕ → Bool) :=
  propLogic40 _ _ Shared01.fact194 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact15 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic77 _ _ Shared01.fact181 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact16 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact14 fact15 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact17 : TopologyByExample.CoreCompactSpace (ℕ → Bool) :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ → Bool)))
private theorem fact18 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic57 _ _ _ fact17 Shared01.fact10 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact19 : CompactSpace (ℕ → Bool) :=
  propLogic40 _ _ Shared01.fact181 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact20 : CompactSpace (sp56) :=
  propLogic57 _ _ _ fact19 Shared01.fact7 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact21 : LocallyCompactSpace (sp56) :=
  propLogic57 _ _ _ fact16 Shared01.fact9 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact22 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic40 _ _ Shared01.fact202 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact23 : PrespectralSpace (ℕ → Bool) :=
  propLogic22 _ _ _ fact22 fact16 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ → Bool)))
private theorem fact24 : PrespectralSpace (sp56) :=
  propLogic57 _ _ _ fact23 Shared01.fact8 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact25 : T2Space (ℕ → Bool) :=
  propLogic40 _ _ Shared01.fact191 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact26 : TopologyByExample.KCSpace (ℕ → Bool) :=
  propLogic4 _ _ fact25 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → Bool)))
private theorem fact27 : TopologyByExample.CoherentSpace (ℕ → Bool) :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → Bool)))
private theorem fact28 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic57 _ _ _ fact27 Shared01.fact6 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact29 : T0Space (ℕ → Bool) :=
  propLogic40 _ _ Shared01.fact196 («conditional_rule.countable-power-t0» (X := (Bool)))
private theorem fact30 : SecondCountableTopology (ℕ → Bool) :=
  propLogic40 _ _ Shared01.fact188 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact31 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact32 : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) :=
  propLogic78 _ _ _ _ fact29 fact30 fact31 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (ℕ → Bool)))
private theorem fact33 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic46 _ _ _ fact32 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact34 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic44 _ _ _ Shared01.fact25 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact35 : ¬(Finite (sp56)) :=
  propLogic44 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact36 : ¬(Countable (sp56)) :=
  propLogic46 _ _ _ fact31 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact37 : ¬(FirstCountableTopology (sp56)) :=
  propLogic44 _ _ _ Shared01.fact0 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact38 : ¬(SecondCountableTopology (sp56)) :=
  propLogic44 _ _ _ Shared01.fact19 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact39 : ¬(BaireSpace (sp56)) :=
  propLogic44 _ _ _ Shared01.fact4 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact40 : T0Space (sp56) :=
  propLogic57 _ _ _ fact29 Shared01.fact22 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact41 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h83 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h84 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact170 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact42 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic44 _ _ _ fact41 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact43 : ¬(T1Space (sp18)) :=
  propLogic46 _ _ _ Shared01.fact77 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact44 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic46 _ _ _ Shared01.fact72 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact45 : ¬(T2Space (sp18)) :=
  propLogic46 _ _ _ Shared01.fact78 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact46 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic46 _ _ _ Shared01.fact67 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact47 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic46 _ _ _ Shared01.fact71 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact48 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic46 _ _ _ Shared01.fact75 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact49 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h101 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h102 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact50 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic44 _ _ _ fact49 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact51 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic46 _ _ _ Shared01.fact74 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact52 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h109 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h110 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact53 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic44 _ _ _ fact52 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact54 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h115 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h116 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact55 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic44 _ _ _ fact54 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact56 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact10 Shared03.fact183 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact57 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic57 _ _ _ Shared01.fact63 fact56 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact58 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact7 Shared03.fact181 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact59 : CompactSpace (sp18) :=
  propLogic57 _ _ _ Shared01.fact60 fact58 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact60 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact9 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact61 : LocallyCompactSpace (sp18) :=
  propLogic57 _ _ _ Shared01.fact62 fact60 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact62 : PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact8 Shared03.fact182 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact63 : PrespectralSpace (sp18) :=
  propLogic57 _ _ _ Shared01.fact61 fact62 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact64 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact5 Shared03.fact179 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact65 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact66 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic57 _ _ _ Shared01.fact59 fact65 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact67 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic46 _ _ _ Shared01.fact73 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact68 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic46 _ _ _ Shared01.fact80 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact69 : ¬(Finite (sp18)) :=
  propLogic46 _ _ _ Shared01.fact69 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact70 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact11 Shared03.fact184 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact71 : Countable (sp18) :=
  propLogic57 _ _ _ Shared01.fact66 fact70 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact72 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h153 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic48 _ _ Shared01.fact0 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact73 : ¬(FirstCountableTopology (sp18)) :=
  propLogic44 _ _ _ fact72 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact74 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h158 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic48 _ _ Shared01.fact19 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact75 : ¬(SecondCountableTopology (sp18)) :=
  propLogic44 _ _ _ fact74 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact76 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h163 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  have _h164 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic55 _ _ _ _ _ _ _ Shared01.fact4 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact77 : ¬(BaireSpace (sp18)) :=
  propLogic44 _ _ _ fact76 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact78 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact22 Shared03.fact169 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact79 : T0Space (sp18) :=
  propLogic57 _ _ _ Shared01.fact64 fact78 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact80 : TopologyByExample.TDSpace (sp38) :=
  propLogic61 _ _ _ Shared01.fact76 Shared01.fact21 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact81 : ¬(T1Space (sp38)) :=
  propLogic52 _ _ _ Shared01.fact77 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact82 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic54 _ _ _ Shared01.fact16 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact83 : ¬(T2Space (sp38)) :=
  propLogic54 _ _ _ Shared01.fact23 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact84 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic52 _ _ _ Shared01.fact67 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact85 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic54 _ _ _ Shared01.fact15 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact86 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic54 _ _ _ Shared01.fact20 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact87 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic54 _ _ _ Shared01.fact1 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact88 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic54 _ _ _ Shared01.fact18 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact89 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic54 _ _ _ Shared01.fact3 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact90 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic54 _ _ _ Shared01.fact2 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact91 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic61 _ _ _ Shared01.fact63 Shared01.fact10 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact92 : CompactSpace (sp38) :=
  propLogic61 _ _ _ Shared01.fact60 Shared01.fact7 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact93 : LocallyCompactSpace (sp38) :=
  propLogic61 _ _ _ Shared01.fact62 Shared01.fact9 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact94 : PrespectralSpace (sp38) :=
  propLogic61 _ _ _ Shared01.fact61 Shared01.fact8 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact95 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic61 _ _ _ Shared01.fact59 Shared01.fact6 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact96 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic52 _ _ _ Shared01.fact73 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact97 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic54 _ _ _ Shared01.fact25 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : ¬(Finite (sp38)) :=
  propLogic54 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact99 : Countable (sp38) :=
  propLogic61 _ _ _ Shared01.fact66 Shared01.fact11 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact100 : ¬(FirstCountableTopology (sp38)) :=
  propLogic54 _ _ _ Shared01.fact0 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact101 : ¬(SecondCountableTopology (sp38)) :=
  propLogic54 _ _ _ Shared01.fact19 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact102 : ¬(BaireSpace (sp38)) :=
  propLogic54 _ _ _ Shared01.fact4 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact103 : T0Space (sp38) :=
  propLogic61 _ _ _ Shared01.fact64 Shared01.fact22 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact104 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic60 _ _ _ Shared02.fact227 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact105 : ¬(T1Space (sp34)) :=
  have h224 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h225 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h224
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h225
  have _h223 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h224
    let h_nonempty := h225
    exact (inferInstance))
  have _h226 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact106 : ¬(T1Space (sp15)) :=
  propLogic59 _ _ _ fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact107 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have h232 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h233 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h232
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h233
  have _h231 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h232
    let h_nonempty := h233
    exact (inferInstance))
  have _h234 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact43 («conditional_rule.product-kc-space-factors» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact108 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic59 _ _ _ fact107 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact109 : ¬(T2Space (sp34)) :=
  have h240 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h241 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h240
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h241
  have _h239 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h240
    let h_nonempty := h241
    exact (inferInstance))
  have _h242 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact47 («conditional_rule.product-t2» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact110 : ¬(T2Space (sp15)) :=
  propLogic59 _ _ _ fact109 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact111 : ¬(TopologyByExample.DSpace (sp34)) :=
  have h248 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h249 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h248
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h249
  have _h247 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h248
    let h_nonempty := h249
    exact (inferInstance))
  have _h250 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact112 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic59 _ _ _ fact111 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact113 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  have h256 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h257 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h256
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h257
  have _h255 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h256
    let h_nonempty := h257
    exact (inferInstance))
  have _h258 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact114 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic59 _ _ _ fact113 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact115 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  have h264 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h265 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h264
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h265
  have _h263 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h264
    let h_nonempty := h265
    exact (inferInstance))
  have _h266 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact116 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic59 _ _ _ fact115 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact117 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic60 _ _ _ Shared02.fact210 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact118 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  have h274 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h275 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h274
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h275
  have _h273 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h274
    let h_nonempty := h275
    exact (inferInstance))
  have _h276 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact39 («conditional_rule.product-scott-transfers» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact119 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic59 _ _ _ fact118 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact120 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic60 _ _ _ Shared02.fact212 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact121 : TopologyByExample.CSpace (sp34) :=
  propLogic1 _ _ _ Shared00.fact22 Shared02.fact186 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact122 : TopologyByExample.CSpace (sp15) :=
  propLogic58 _ _ _ Shared02.fact214 fact121 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact123 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic1 _ _ _ Shared00.fact35 Shared02.fact191 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact124 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic58 _ _ _ Shared02.fact218 fact123 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact125 : ¬(CompactSpace (sp15)) :=
  propLogic60 _ _ _ Shared02.fact216 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact126 : LocallyCompactSpace (sp34) :=
  propLogic1 _ _ _ Shared00.fact34 Shared02.fact190 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact127 : LocallyCompactSpace (sp15) :=
  propLogic58 _ _ _ Shared02.fact217 fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact128 : ¬(PrespectralSpace (sp15)) :=
  propLogic60 _ _ _ Shared02.fact211 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact129 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  have h300 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h301 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h300
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h301
  have _h299 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h300
    let h_nonempty := h301
    exact (inferInstance))
  have _h302 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared02.fact187 («conditional_rule.product-coherent-transfers» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact130 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic59 _ _ _ fact129 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact131 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  have h308 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h309 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h308
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h309
  have _h307 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h308
    let h_nonempty := h309
    exact (inferInstance))
  have _h310 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact197 («conditional_rule.product-noetherian» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact132 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic59 _ _ _ fact131 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact133 : ¬(ZeroDimensionalSpace (sp34)) :=
  have h316 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h317 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h316
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h317
  have _h315 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h316
    let h_nonempty := h317
    exact (inferInstance))
  have _h318 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact48 («conditional_rule.product-zero-dimensional» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact134 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic59 _ _ _ fact133 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact135 : ¬(Finite (sp34)) :=
  have h324 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h325 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h324
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h325
  have _h323 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h324
    let h_nonempty := h325
    exact (inferInstance))
  have _h326 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact40 («conditional_rule.product-finite» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact136 : ¬(Finite (sp15)) :=
  propLogic59 _ _ _ fact135 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact137 : ¬(Countable (sp34)) :=
  have h332 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h333 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h332
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h333
  have _h331 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h332
    let h_nonempty := h333
    exact (inferInstance))
  have _h334 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact36 («conditional_rule.product-countable» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact138 : ¬(Countable (sp15)) :=
  propLogic59 _ _ _ fact137 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact139 : FirstCountableTopology (sp34) :=
  propLogic1 _ _ _ Shared00.fact41 Shared02.fact195 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact140 : FirstCountableTopology (sp15) :=
  propLogic58 _ _ _ Shared02.fact221 fact139 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact141 : ¬(SecondCountableTopology (sp34)) :=
  have _h343 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic48 _ _ Shared00.fact31 («conditional_rule.product-second-countable-first-factor» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact142 : ¬(SecondCountableTopology (sp15)) :=
  propLogic59 _ _ _ fact141 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact143 : ¬(BaireSpace (sp15)) :=
  propLogic60 _ _ _ Shared02.fact213 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact144 : T0Space (sp34) :=
  propLogic1 _ _ _ Shared00.fact38 Shared02.fact200 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact145 : T0Space (sp15) :=
  propLogic58 _ _ _ Shared02.fact207 fact144 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp34)))
private theorem fact146 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic43 _ _ fact104 («conditional_rule.open-extension-t-d» (X := (sp15)))
private theorem fact147 : ¬(T1Space (sp5)) :=
  have h356 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h356
  have _h355 : Nonempty (sp15) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp15)))
private theorem fact148 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have h360 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h360
  have _h359 : Nonempty (sp15) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp15)))
private theorem fact149 : ¬(T2Space (sp5)) :=
  have h364 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h364
  have _h363 : Nonempty (sp15) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp15)))
private theorem fact150 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic43 _ _ fact112 («conditional_rule.open-extension-d-space» (X := (sp15)))
private theorem fact151 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic43 _ _ fact114 («conditional_rule.open-extension-well-filtered» (X := (sp15)))
private theorem fact152 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic43 _ _ fact116 («conditional_rule.open-extension-sober» (X := (sp15)))
private theorem fact153 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic43 _ _ fact117 («conditional_rule.open-extension-alexandrov» (X := (sp15)))
private theorem fact154 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic43 _ _ fact119 («conditional_rule.open-extension-scott» (X := (sp15)))
private theorem fact155 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic43 _ _ fact120 («conditional_rule.open-extension-b-space» (X := (sp15)))
private theorem fact156 : TopologyByExample.CSpace (sp5) :=
  propLogic40 _ _ fact122 («conditional_rule.open-extension-c-space» (X := (sp15)))
private theorem fact157 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic40 _ _ fact124 («conditional_rule.open-extension-core-compact» (X := (sp15)))
private theorem fact158 : CompactSpace (sp5) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp15)))
private theorem fact159 : LocallyCompactSpace (sp5) :=
  propLogic40 _ _ fact127 («conditional_rule.open-extension-locally-compact» (X := (sp15)))
private theorem fact160 : ¬(PrespectralSpace (sp5)) :=
  propLogic43 _ _ fact128 («conditional_rule.open-extension-compact-open-basis» (X := (sp15)))
private theorem fact161 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic43 _ _ fact130 («conditional_rule.open-extension-coherent» (X := (sp15)))
private theorem fact162 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic43 _ _ fact132 («conditional_rule.open-extension-noetherian» (X := (sp15)))
private theorem fact163 : ¬(ZeroDimensionalSpace (sp5)) :=
  have h394 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h394
  have _h393 : Nonempty (sp15) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact164 : ¬(Finite (sp5)) :=
  propLogic43 _ _ fact136 («conditional_rule.open-extension-finite» (X := (sp15)))
private theorem fact165 : ¬(Countable (sp5)) :=
  propLogic43 _ _ fact138 («conditional_rule.open-extension-countable» (X := (sp15)))
private theorem fact166 : FirstCountableTopology (sp5) :=
  propLogic40 _ _ fact140 («conditional_rule.open-extension-first-countable» (X := (sp15)))
private theorem fact167 : ¬(SecondCountableTopology (sp5)) :=
  propLogic43 _ _ fact142 («conditional_rule.open-extension-second-countable» (X := (sp15)))
private theorem fact168 : ¬(BaireSpace (sp5)) :=
  propLogic43 _ _ fact143 («conditional_rule.open-extension-baire» (X := (sp15)))
private theorem fact169 : T0Space (sp5) :=
  propLogic40 _ _ fact145 («conditional_rule.open-extension-t0» (X := (sp15)))
private theorem fact170 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic60 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact171 : ¬(T1Space (sp24)) :=
  propLogic60 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact172 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic60 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact173 : ¬(T2Space (sp24)) :=
  propLogic60 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact174 : ¬(TopologyByExample.DSpace (sp41)) :=
  have h419 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h420 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h419
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h420
  have _h418 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h419
    let h_nonempty := h420
    exact (inferInstance))
  have _h421 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact175 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic59 _ _ _ fact174 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact176 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  have h427 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h428 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h427
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h428
  have _h426 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h427
    let h_nonempty := h428
    exact (inferInstance))
  have _h429 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact177 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic59 _ _ _ fact176 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact178 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  have h435 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h436 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h435
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h436
  have _h434 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h435
    let h_nonempty := h436
    exact (inferInstance))
  have _h437 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact179 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic59 _ _ _ fact178 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact180 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic60 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact181 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  have h445 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h446 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h445
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h446
  have _h444 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h445
    let h_nonempty := h446
    exact (inferInstance))
  have _h447 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact39 («conditional_rule.product-scott-transfers» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact182 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic59 _ _ _ fact181 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact183 : TopologyByExample.BSpace (sp41) :=
  propLogic1 _ _ _ Shared00.fact20 Shared02.fact160 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact184 : TopologyByExample.BSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact172 fact183 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact185 : TopologyByExample.CSpace (sp41) :=
  propLogic1 _ _ _ Shared00.fact22 Shared02.fact162 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact186 : TopologyByExample.CSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact173 fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact187 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic1 _ _ _ Shared00.fact35 Shared02.fact168 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact188 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact183 fact187 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact189 : CompactSpace (sp41) :=
  propLogic1 _ _ _ Shared00.fact25 Shared02.fact165 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact190 : CompactSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact181 fact189 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact191 : LocallyCompactSpace (sp41) :=
  propLogic1 _ _ _ Shared00.fact34 Shared02.fact167 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact192 : LocallyCompactSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact174 fact191 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact193 : PrespectralSpace (sp41) :=
  propLogic1 _ _ _ Shared00.fact26 Shared02.fact166 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact194 : PrespectralSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact182 fact193 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact195 : TopologicalSpace.NoetherianSpace (sp41) :=
  propLogic1 _ _ _ Shared00.fact23 Shared02.fact163 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact196 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp41)))
private theorem fact197 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact180 fact196 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact198 : TopologicalSpace.NoetherianSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact179 fact195 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact199 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic60 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact200 : ¬(Finite (sp24)) :=
  propLogic60 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact201 : ¬(Countable (sp41)) :=
  have h489 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h490 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h489
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h490
  have _h488 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h489
    let h_nonempty := h490
    exact (inferInstance))
  have _h491 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact36 («conditional_rule.product-countable» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact202 : ¬(Countable (sp24)) :=
  propLogic59 _ _ _ fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact203 : FirstCountableTopology (sp41) :=
  propLogic1 _ _ _ Shared00.fact41 Shared02.fact172 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact204 : FirstCountableTopology (sp24) :=
  propLogic58 _ _ _ Shared03.fact187 fact203 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact205 : ¬(SecondCountableTopology (sp41)) :=
  have _h500 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ Shared00.fact31 («conditional_rule.product-second-countable-first-factor» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact206 : ¬(SecondCountableTopology (sp24)) :=
  propLogic59 _ _ _ fact205 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact207 : ¬(BaireSpace (sp41)) :=
  have h506 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h507 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h506
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h507
  have _h505 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h506
    let h_nonempty := h507
    exact (inferInstance))
  have _h508 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic62 _ _ _ _ _ _ _ Shared02.fact161 («conditional_rule.product-baire-transfers» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact208 : ¬(BaireSpace (sp24)) :=
  propLogic59 _ _ _ fact207 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact209 : T0Space (sp41) :=
  propLogic1 _ _ _ Shared00.fact38 Shared02.fact176 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact210 : T0Space (sp24) :=
  propLogic58 _ _ _ Shared03.fact169 fact209 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact211 : TopologyByExample.TDSpace (sp41) :=
  propLogic1 _ _ _ Shared00.fact45 Shared02.fact179 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact212 : ¬(T1Space (sp41)) :=
  have h519 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h520 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h519
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h520
  have _h518 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h519
    let h_nonempty := h520
    exact (inferInstance))
  have _h521 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact213 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have h525 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h526 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h525
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h526
  have _h524 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h525
    let h_nonempty := h526
    exact (inferInstance))
  have _h527 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact43 («conditional_rule.product-kc-space-factors» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact214 : ¬(T2Space (sp41)) :=
  have h531 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h532 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h531
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h532
  have _h530 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h531
    let h_nonempty := h532
    exact (inferInstance))
  have _h533 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact47 («conditional_rule.product-t2» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact215 : AlexandrovDiscrete (sp41) :=
  propLogic1 _ _ _ Shared00.fact19 Shared02.fact159 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp41)) :=
  have h539 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h540 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h539
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h540
  have _h538 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h539
    let h_nonempty := h540
    exact (inferInstance))
  have _h541 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact48 («conditional_rule.product-zero-dimensional» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact217 : ¬(Finite (sp41)) :=
  have h545 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h546 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h545
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h546
  have _h544 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h545
    let h_nonempty := h546
    exact (inferInstance))
  have _h547 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact40 («conditional_rule.product-finite» (X := (sp62)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact218 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic60 _ _ _ Shared02.fact227 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact219 : ¬(T1Space (sp39)) :=
  have h554 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h555 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h554
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h555
  have _h553 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h554
    let h_nonempty := h555
    exact (inferInstance))
  have _h556 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact77 («conditional_rule.product-t1» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact220 : ¬(T1Space (sp20)) :=
  propLogic59 _ _ _ fact219 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact221 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have h562 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h563 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h562
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h563
  have _h561 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h562
    let h_nonempty := h563
    exact (inferInstance))
  have _h564 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic56 _ _ _ Shared01.fact72 («conditional_rule.product-kc-space-factors» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact222 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic59 _ _ _ fact221 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact223 : ¬(T2Space (sp39)) :=
  have h570 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h571 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h570
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h571
  have _h569 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h570
    let h_nonempty := h571
    exact (inferInstance))
  have _h572 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact78 («conditional_rule.product-t2» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact224 : ¬(T2Space (sp20)) :=
  propLogic59 _ _ _ fact223 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact225 : ¬(TopologyByExample.DSpace (sp39)) :=
  have h578 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h579 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h578
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h579
  have _h577 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h578
    let h_nonempty := h579
    exact (inferInstance))
  have _h580 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact67 («conditional_rule.product-d-space» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact226 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic59 _ _ _ fact225 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact227 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  have h586 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h587 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h586
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h587
  have _h585 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h586
    let h_nonempty := h587
    exact (inferInstance))
  have _h588 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact71 («conditional_rule.product-well-filtered-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact228 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic59 _ _ _ fact227 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact229 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  have h594 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h595 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h594
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h595
  have _h593 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h594
    let h_nonempty := h595
    exact (inferInstance))
  have _h596 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact75 («conditional_rule.product-sober» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact230 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic59 _ _ _ fact229 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact231 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic60 _ _ _ Shared02.fact210 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact232 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  have h604 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h605 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h604
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h605
  have _h603 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h604
    let h_nonempty := h605
    exact (inferInstance))
  have _h606 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact74 («conditional_rule.product-scott-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact233 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic59 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact234 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic60 _ _ _ Shared02.fact212 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact235 : TopologyByExample.CSpace (sp65) :=
  propLogic0 _ _ Shared01.fact57 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp65)))
private theorem fact236 : TopologyByExample.CSpace (sp39) :=
  propLogic1 _ _ _ fact235 Shared02.fact186 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact237 : TopologyByExample.CSpace (sp20) :=
  propLogic58 _ _ _ Shared02.fact214 fact236 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact238 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic1 _ _ _ Shared01.fact63 Shared02.fact191 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact239 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic58 _ _ _ Shared02.fact218 fact238 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact240 : ¬(CompactSpace (sp20)) :=
  propLogic60 _ _ _ Shared02.fact216 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact241 : LocallyCompactSpace (sp39) :=
  propLogic1 _ _ _ Shared01.fact62 Shared02.fact190 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact242 : LocallyCompactSpace (sp20) :=
  propLogic58 _ _ _ Shared02.fact217 fact241 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact243 : ¬(PrespectralSpace (sp20)) :=
  propLogic60 _ _ _ Shared02.fact211 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact244 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  have h632 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h633 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h632
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h633
  have _h631 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h632
    let h_nonempty := h633
    exact (inferInstance))
  have _h634 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared02.fact187 («conditional_rule.product-coherent-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact245 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic59 _ _ _ fact244 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact246 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have h640 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h641 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h640
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h641
  have _h639 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h640
    let h_nonempty := h641
    exact (inferInstance))
  have _h642 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact73 («conditional_rule.product-noetherian» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact247 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic59 _ _ _ fact246 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact248 : ¬(ZeroDimensionalSpace (sp39)) :=
  have h648 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h649 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h648
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h649
  have _h647 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h648
    let h_nonempty := h649
    exact (inferInstance))
  have _h650 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact80 («conditional_rule.product-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact249 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic59 _ _ _ fact248 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact250 : ¬(Finite (sp39)) :=
  have h656 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h657 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h656
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h657
  have _h655 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h656
    let h_nonempty := h657
    exact (inferInstance))
  have _h658 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact69 («conditional_rule.product-finite» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact251 : ¬(Finite (sp20)) :=
  propLogic59 _ _ _ fact250 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact252 : ¬(Countable (sp20)) :=
  propLogic60 _ _ _ Shared02.fact209 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact253 : FirstCountableTopology (sp39) :=
  propLogic1 _ _ _ Shared01.fact70 Shared02.fact195 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact254 : FirstCountableTopology (sp20) :=
  propLogic58 _ _ _ Shared02.fact221 fact253 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact255 : SecondCountableTopology (sp39) :=
  propLogic1 _ _ _ Shared01.fact65 Shared02.fact198 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact256 : SecondCountableTopology (sp20) :=
  propLogic58 _ _ _ Shared02.fact208 fact255 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact257 : ¬(BaireSpace (sp20)) :=
  propLogic60 _ _ _ Shared02.fact213 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact258 : T0Space (sp39) :=
  propLogic1 _ _ _ Shared01.fact64 Shared02.fact200 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact259 : T0Space (sp20) :=
  propLogic58 _ _ _ Shared02.fact207 fact258 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp39)))
private theorem fact260 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic43 _ _ fact218 («conditional_rule.open-extension-t-d» (X := (sp20)))
private theorem fact261 : ¬(T1Space (sp11)) :=
  have h681 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h681
  have _h680 : Nonempty (sp20) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp20)))
private theorem fact262 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have h685 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h685
  have _h684 : Nonempty (sp20) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp20)))
private theorem fact263 : ¬(T2Space (sp11)) :=
  have h689 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h689
  have _h688 : Nonempty (sp20) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp20)))
private theorem fact264 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic43 _ _ fact226 («conditional_rule.open-extension-d-space» (X := (sp20)))
private theorem fact265 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic43 _ _ fact228 («conditional_rule.open-extension-well-filtered» (X := (sp20)))
private theorem fact266 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic43 _ _ fact230 («conditional_rule.open-extension-sober» (X := (sp20)))
private theorem fact267 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic43 _ _ fact231 («conditional_rule.open-extension-alexandrov» (X := (sp20)))
private theorem fact268 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic43 _ _ fact233 («conditional_rule.open-extension-scott» (X := (sp20)))
private theorem fact269 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic43 _ _ fact234 («conditional_rule.open-extension-b-space» (X := (sp20)))
private theorem fact270 : TopologyByExample.CSpace (sp11) :=
  propLogic40 _ _ fact237 («conditional_rule.open-extension-c-space» (X := (sp20)))
private theorem fact271 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic40 _ _ fact239 («conditional_rule.open-extension-core-compact» (X := (sp20)))
private theorem fact272 : CompactSpace (sp11) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp20)))
private theorem fact273 : LocallyCompactSpace (sp11) :=
  propLogic40 _ _ fact242 («conditional_rule.open-extension-locally-compact» (X := (sp20)))
private theorem fact274 : ¬(PrespectralSpace (sp11)) :=
  propLogic43 _ _ fact243 («conditional_rule.open-extension-compact-open-basis» (X := (sp20)))
private theorem fact275 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic43 _ _ fact245 («conditional_rule.open-extension-coherent» (X := (sp20)))
private theorem fact276 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic43 _ _ fact247 («conditional_rule.open-extension-noetherian» (X := (sp20)))
private theorem fact277 : ¬(ZeroDimensionalSpace (sp11)) :=
  have h719 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h719
  have _h718 : Nonempty (sp20) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact278 : ¬(Finite (sp11)) :=
  propLogic43 _ _ fact251 («conditional_rule.open-extension-finite» (X := (sp20)))
private theorem fact279 : ¬(Countable (sp11)) :=
  propLogic43 _ _ fact252 («conditional_rule.open-extension-countable» (X := (sp20)))
private theorem fact280 : FirstCountableTopology (sp11) :=
  propLogic40 _ _ fact254 («conditional_rule.open-extension-first-countable» (X := (sp20)))
private theorem fact281 : SecondCountableTopology (sp11) :=
  propLogic40 _ _ fact256 («conditional_rule.open-extension-second-countable» (X := (sp20)))
private theorem fact282 : ¬(BaireSpace (sp11)) :=
  propLogic43 _ _ fact257 («conditional_rule.open-extension-baire» (X := (sp20)))
private theorem fact283 : T0Space (sp11) :=
  propLogic40 _ _ fact259 («conditional_rule.open-extension-t0» (X := (sp20)))
private theorem fact284 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic54 _ _ _ Shared00.fact225 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact285 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic52 _ _ _ fact284 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact286 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic52 _ _ _ Shared03.fact98 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact287 : ¬(T1Space (sp0)) :=
  propLogic52 _ _ _ fact286 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact288 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic52 _ _ _ Shared03.fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact289 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic52 _ _ _ fact288 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact290 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic52 _ _ _ Shared03.fact99 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact291 : ¬(T2Space (sp0)) :=
  propLogic52 _ _ _ fact290 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact292 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic60 _ _ _ Shared02.fact170 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact293 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic54 _ _ _ fact292 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact294 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic60 _ _ _ Shared02.fact177 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact295 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic54 _ _ _ fact294 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact296 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic60 _ _ _ Shared02.fact178 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact297 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic54 _ _ _ fact296 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact298 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic54 _ _ _ Shared00.fact211 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact299 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic52 _ _ _ fact298 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact300 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic59 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact301 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic54 _ _ _ fact300 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact302 : TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic61 _ _ _ Shared03.fact66 Shared00.fact212 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact303 : TopologyByExample.BSpace (sp39) :=
  propLogic1 _ _ _ Shared01.fact57 Shared02.fact185 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact304 : TopologyByExample.BSpace (sp22) :=
  propLogic58 _ _ _ Shared02.fact160 fact303 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact305 : TopologyByExample.BSpace (sp0) :=
  propLogic61 _ _ _ fact302 fact304 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact306 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic61 _ _ _ Shared03.fact70 Shared00.fact213 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact307 : TopologyByExample.CSpace (sp22) :=
  propLogic58 _ _ _ Shared02.fact162 fact236 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact308 : TopologyByExample.CSpace (sp0) :=
  propLogic61 _ _ _ fact306 fact307 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact309 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic61 _ _ _ Shared03.fact78 Shared00.fact222 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact310 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic58 _ _ _ Shared02.fact168 fact238 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact311 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic61 _ _ _ fact309 fact310 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact312 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic52 _ _ _ Shared03.fact74 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact313 : ¬(CompactSpace (sp0)) :=
  propLogic52 _ _ _ fact312 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact314 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic61 _ _ _ Shared03.fact77 Shared00.fact214 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact315 : LocallyCompactSpace (sp22) :=
  propLogic58 _ _ _ Shared02.fact167 fact241 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact316 : LocallyCompactSpace (sp0) :=
  propLogic61 _ _ _ fact314 fact315 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact317 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic61 _ _ _ Shared03.fact75 Shared00.fact221 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact318 : PrespectralSpace (sp39) :=
  propLogic1 _ _ _ Shared01.fact61 Shared02.fact189 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact319 : PrespectralSpace (sp22) :=
  propLogic58 _ _ _ Shared02.fact166 fact318 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact320 : PrespectralSpace (sp0) :=
  propLogic61 _ _ _ fact317 fact319 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact321 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic59 _ _ _ fact244 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact322 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic54 _ _ _ fact321 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact323 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic52 _ _ _ Shared03.fact87 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact324 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic52 _ _ _ fact323 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact325 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic52 _ _ _ Shared03.fact85 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact326 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic52 _ _ _ fact325 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact327 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic52 _ _ _ Shared03.fact81 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact328 : ¬(Finite (sp0)) :=
  propLogic52 _ _ _ fact327 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact329 : ¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic54 _ _ _ Shared00.fact210 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact330 : ¬(Countable (sp0)) :=
  propLogic52 _ _ _ fact329 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact331 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic61 _ _ _ Shared03.fact82 Shared00.fact224 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact332 : FirstCountableTopology (sp22) :=
  propLogic58 _ _ _ Shared02.fact172 fact253 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact333 : FirstCountableTopology (sp0) :=
  propLogic61 _ _ _ fact331 fact332 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact334 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic61 _ _ _ Shared03.fact92 Shared00.fact209 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact335 : SecondCountableTopology (sp22) :=
  propLogic58 _ _ _ Shared02.fact175 fact255 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact336 : SecondCountableTopology (sp0) :=
  propLogic61 _ _ _ fact334 fact335 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact337 : ¬(BaireSpace (sp22)) :=
  propLogic60 _ _ _ Shared02.fact161 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact338 : ¬(BaireSpace (sp0)) :=
  propLogic54 _ _ _ fact337 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact339 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic61 _ _ _ Shared03.fact95 Shared00.fact208 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact340 : T0Space (sp22) :=
  propLogic58 _ _ _ Shared02.fact176 fact258 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact341 : T0Space (sp0) :=
  propLogic61 _ _ _ fact339 fact340 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := (sp22)))
private theorem fact342 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic60 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact343 : ¬(T1Space (sp26)) :=
  propLogic60 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact344 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic60 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact345 : ¬(T2Space (sp26)) :=
  propLogic60 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact346 : ¬(TopologyByExample.DSpace (sp47)) :=
  have _h859 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h860 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact170 («conditional_rule.product-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact347 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic59 _ _ _ fact346 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact348 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  have _h865 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h866 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic79 _ _ _ _ _ Shared02.fact177 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact349 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic59 _ _ _ fact348 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact350 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  have _h871 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h872 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact178 («conditional_rule.product-sober» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact351 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic59 _ _ _ fact350 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact352 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic60 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact353 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  have _h879 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h880 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact34 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact354 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic59 _ _ _ fact353 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact355 : ¬(TopologyByExample.BSpace (sp47)) :=
  have _h885 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h886 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact18 («conditional_rule.product-b-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact356 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic59 _ _ _ fact355 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact357 : ¬(TopologyByExample.CSpace (sp47)) :=
  have _h891 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h892 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact17 («conditional_rule.product-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact358 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic59 _ _ _ fact357 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact359 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic1 _ _ _ Shared03.fact26 Shared02.fact168 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact360 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic58 _ _ _ Shared03.fact183 fact359 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact361 : CompactSpace (sp47) :=
  propLogic1 _ _ _ Shared03.fact25 Shared02.fact165 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact362 : CompactSpace (sp26) :=
  propLogic58 _ _ _ Shared03.fact181 fact361 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact363 : LocallyCompactSpace (sp47) :=
  propLogic1 _ _ _ Shared03.fact20 Shared02.fact167 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact364 : LocallyCompactSpace (sp26) :=
  propLogic58 _ _ _ Shared03.fact174 fact363 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact365 : PrespectralSpace (sp47) :=
  propLogic1 _ _ _ Shared03.fact19 Shared02.fact166 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact366 : PrespectralSpace (sp26) :=
  propLogic58 _ _ _ Shared03.fact182 fact365 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact367 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  have _h913 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h914 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic64 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact368 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic59 _ _ _ fact367 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact369 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  have _h919 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h920 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact33 («conditional_rule.product-noetherian» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact370 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic59 _ _ _ fact369 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact371 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic60 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact372 : ¬(Finite (sp26)) :=
  propLogic60 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact373 : ¬(Countable (sp47)) :=
  have _h929 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h930 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact27 («conditional_rule.product-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact374 : ¬(Countable (sp26)) :=
  propLogic59 _ _ _ fact373 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact375 : FirstCountableTopology (sp47) :=
  propLogic1 _ _ _ Shared03.fact31 Shared02.fact172 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact376 : FirstCountableTopology (sp26) :=
  propLogic58 _ _ _ Shared03.fact187 fact375 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact377 : SecondCountableTopology (sp47) :=
  propLogic1 _ _ _ Shared03.fact30 Shared02.fact175 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact378 : SecondCountableTopology (sp26) :=
  propLogic58 _ _ _ Shared03.fact186 fact377 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact379 : ¬(BaireSpace (sp47)) :=
  have _h943 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h944 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic62 _ _ _ _ _ _ _ Shared02.fact161 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact380 : ¬(BaireSpace (sp26)) :=
  propLogic59 _ _ _ fact379 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact381 : T0Space (sp47) :=
  propLogic1 _ _ _ Shared03.fact36 Shared02.fact176 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact382 : T0Space (sp26) :=
  propLogic58 _ _ _ Shared03.fact169 fact381 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact383 : TopologyByExample.TDSpace (sp47) :=
  propLogic1 _ _ _ Shared03.fact35 Shared02.fact179 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact384 : ¬(T1Space (sp47)) :=
  have _h954 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h955 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact180 («conditional_rule.product-t1» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact385 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h958 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h959 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact386 : ¬(T2Space (sp47)) :=
  have _h962 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h963 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact387 : ¬(AlexandrovDiscrete (sp47)) :=
  have _h966 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h967 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact16 («conditional_rule.product-alexandrov» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact388 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h970 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h971 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact14 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact389 : ¬(Finite (sp47)) :=
  have _h974 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h975 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact29 («conditional_rule.product-finite» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact390 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic60 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact391 : ¬(T1Space (sp30)) :=
  propLogic60 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact392 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic60 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact393 : ¬(T2Space (sp30)) :=
  propLogic60 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact394 : TopologyByExample.DSpace (sp54) :=
  propLogic1 _ _ _ Shared01.fact86 Shared03.fact28 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact395 : TopologyByExample.DSpace (sp30) :=
  propLogic58 _ _ _ Shared03.fact175 fact394 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact396 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  have h992 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h992
  have _h991 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h992
    exact (inferInstance))
  have _h993 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact87 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact397 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic59 _ _ _ fact396 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact398 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  have h999 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h999
  have _h998 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h999
    exact (inferInstance))
  have _h1000 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact399 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic59 _ _ _ fact398 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact400 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic60 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact401 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have h1008 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1008
  have _h1007 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1008
    exact (inferInstance))
  have _h1009 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic79 _ _ _ _ _ Shared03.fact34 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact402 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic59 _ _ _ fact401 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact403 : ¬(TopologyByExample.BSpace (sp54)) :=
  have h1015 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1015
  have _h1014 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1015
    exact (inferInstance))
  have _h1016 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact18 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact404 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic59 _ _ _ fact403 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact405 : ¬(TopologyByExample.CSpace (sp54)) :=
  have h1022 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1022
  have _h1021 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1022
    exact (inferInstance))
  have _h1023 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact17 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact406 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic59 _ _ _ fact405 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact407 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic1 _ _ _ Shared01.fact105 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact408 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic58 _ _ _ Shared03.fact183 fact407 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact409 : CompactSpace (sp54) :=
  propLogic1 _ _ _ Shared01.fact97 Shared03.fact25 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact410 : CompactSpace (sp30) :=
  propLogic58 _ _ _ Shared03.fact181 fact409 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact411 : LocallyCompactSpace (sp54) :=
  propLogic1 _ _ _ Shared01.fact104 Shared03.fact20 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact412 : LocallyCompactSpace (sp30) :=
  propLogic58 _ _ _ Shared03.fact174 fact411 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact413 : PrespectralSpace (sp54) :=
  propLogic1 _ _ _ Shared01.fact98 Shared03.fact19 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact414 : PrespectralSpace (sp30) :=
  propLogic58 _ _ _ Shared03.fact182 fact413 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact415 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have h1045 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1045
  have _h1044 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1045
    exact (inferInstance))
  have _h1046 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact416 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic59 _ _ _ fact415 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact417 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have h1052 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1052
  have _h1051 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1052
    exact (inferInstance))
  have _h1053 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact33 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact418 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic59 _ _ _ fact417 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact419 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic60 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact420 : ¬(Finite (sp30)) :=
  propLogic60 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact421 : ¬(Countable (sp54)) :=
  have h1063 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1063
  have _h1062 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1063
    exact (inferInstance))
  have _h1064 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact27 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact422 : ¬(Countable (sp30)) :=
  propLogic59 _ _ _ fact421 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact423 : FirstCountableTopology (sp54) :=
  propLogic1 _ _ _ Shared01.fact112 Shared03.fact31 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact424 : FirstCountableTopology (sp30) :=
  propLogic58 _ _ _ Shared03.fact187 fact423 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact425 : SecondCountableTopology (sp54) :=
  propLogic1 _ _ _ Shared01.fact111 Shared03.fact30 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact426 : SecondCountableTopology (sp30) :=
  propLogic58 _ _ _ Shared03.fact186 fact425 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact427 : ¬(BaireSpace (sp54)) :=
  have h1078 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1078
  have _h1077 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1078
    exact (inferInstance))
  have _h1079 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ _ _ _ _ Shared01.fact94 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact428 : ¬(BaireSpace (sp30)) :=
  propLogic59 _ _ _ fact427 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact429 : T0Space (sp54) :=
  propLogic1 _ _ _ Shared01.fact116 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact430 : T0Space (sp30) :=
  propLogic58 _ _ _ Shared03.fact169 fact429 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact431 : TopologyByExample.TDSpace (sp54) :=
  propLogic1 _ _ _ Shared01.fact114 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact432 : TopologyByExample.TDSpace (sp35) :=
  propLogic40 _ _ fact431 («conditional_rule.open-extension-t-d» (X := (sp54)))
private theorem fact433 : ¬(T1Space (sp35)) :=
  have h1093 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1093
  have h1092 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1093
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1092
  have h1094 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1094
  have _h1091 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact434 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have h1099 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1099
  have h1098 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1099
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1098
  have h1100 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1100
  have _h1097 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact435 : ¬(T2Space (sp35)) :=
  have h1105 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1105
  have h1104 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1105
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1104
  have h1106 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1106
  have _h1103 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact436 : TopologyByExample.DSpace (sp35) :=
  propLogic40 _ _ fact394 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact437 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic43 _ _ fact396 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact438 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic43 _ _ fact398 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact439 : ¬(AlexandrovDiscrete (sp54)) :=
  have h1117 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1117
  have _h1116 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1117
    exact (inferInstance))
  have _h1118 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact16 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact440 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic43 _ _ fact439 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact441 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic43 _ _ fact401 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact442 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic43 _ _ fact403 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact443 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic43 _ _ fact405 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact444 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic40 _ _ fact407 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact445 : CompactSpace (sp35) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact446 : LocallyCompactSpace (sp35) :=
  propLogic40 _ _ fact411 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact447 : PrespectralSpace (sp35) :=
  propLogic40 _ _ fact413 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact448 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic43 _ _ fact415 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact449 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic43 _ _ fact417 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact450 : ¬(ZeroDimensionalSpace (sp35)) :=
  have h1142 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1142
  have h1141 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1142
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1141
  have h1143 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1143
  have _h1140 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact451 : ¬(Finite (sp54)) :=
  have h1148 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1148
  have _h1147 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1148
    exact (inferInstance))
  have _h1149 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact29 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact452 : ¬(Finite (sp35)) :=
  propLogic43 _ _ fact451 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact453 : ¬(Countable (sp35)) :=
  propLogic43 _ _ fact421 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact454 : FirstCountableTopology (sp35) :=
  propLogic40 _ _ fact423 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact455 : SecondCountableTopology (sp35) :=
  propLogic40 _ _ fact425 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact456 : ¬(BaireSpace (sp35)) :=
  propLogic43 _ _ fact427 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact457 : T0Space (sp35) :=
  propLogic40 _ _ fact429 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact458 : T1Space (sp54) :=
  propLogic1 _ _ _ Shared01.fact85 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact459 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have h1166 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1166
  have _h1165 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1166
    exact (inferInstance))
  have _h1167 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic63 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact460 : ¬(T2Space (sp54)) :=
  have h1171 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1171
  have _h1170 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1171
    exact (inferInstance))
  have _h1172 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact461 : ¬(ZeroDimensionalSpace (sp54)) :=
  have h1176 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1176
  have _h1175 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1176
    exact (inferInstance))
  have _h1177 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact14 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact462 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic60 _ _ _ Shared00.fact225 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact463 : ¬(T1Space (sp4)) :=
  propLogic60 _ _ _ Shared00.fact226 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact464 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic60 _ _ _ Shared00.fact228 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact465 : ¬(T2Space (sp4)) :=
  propLogic60 _ _ _ Shared00.fact231 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact466 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic59 _ _ _ fact292 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact467 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic59 _ _ _ fact294 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact468 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic59 _ _ _ fact296 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact469 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic60 _ _ _ Shared00.fact211 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact470 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic59 _ _ _ fact300 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact471 : TopologyByExample.BSpace (sp4) :=
  propLogic58 _ _ _ Shared00.fact212 fact304 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact472 : TopologyByExample.CSpace (sp4) :=
  propLogic58 _ _ _ Shared00.fact213 fact307 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact473 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic58 _ _ _ Shared00.fact222 fact310 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact474 : CompactSpace (sp39) :=
  propLogic1 _ _ _ Shared01.fact60 Shared02.fact188 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact475 : CompactSpace (sp22) :=
  propLogic58 _ _ _ Shared02.fact165 fact474 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact476 : CompactSpace (sp4) :=
  propLogic58 _ _ _ Shared00.fact220 fact475 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact477 : LocallyCompactSpace (sp4) :=
  propLogic58 _ _ _ Shared00.fact214 fact315 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact478 : PrespectralSpace (sp4) :=
  propLogic58 _ _ _ Shared00.fact221 fact319 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact479 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic59 _ _ _ fact321 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact480 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic60 _ _ _ Shared00.fact229 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact481 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic60 _ _ _ Shared00.fact233 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact482 : ¬(Finite (sp4)) :=
  propLogic60 _ _ _ Shared00.fact223 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact483 : ¬(Countable (sp4)) :=
  propLogic60 _ _ _ Shared00.fact210 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact484 : FirstCountableTopology (sp4) :=
  propLogic58 _ _ _ Shared00.fact224 fact332 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact485 : SecondCountableTopology (sp4) :=
  propLogic58 _ _ _ Shared00.fact209 fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact486 : ¬(BaireSpace (sp4)) :=
  propLogic59 _ _ _ fact337 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact487 : T0Space (sp4) :=
  propLogic58 _ _ _ Shared00.fact208 fact340 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp22)))
private theorem fact488 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact489 : ¬(T1Space (sp36)) :=
  propLogic46 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact490 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic46 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact491 : ¬(T2Space (sp36)) :=
  propLogic46 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact492 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic46 _ _ _ Shared02.fact170 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact493 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic44 _ _ _ fact492 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact494 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic46 _ _ _ Shared02.fact177 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact495 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic44 _ _ _ fact494 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact496 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic46 _ _ _ Shared02.fact178 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact497 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic44 _ _ _ fact496 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact498 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic46 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact499 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic72 _ _ _ Shared01.fact193 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
private theorem fact500 : ¬(AlexandrovDiscrete (ℕ → Bool)) :=
  propLogic5 _ _ fact499 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → Bool)))
private theorem fact501 : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) :=
  propLogic12 _ _ _ fact1 fact500 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → Bool)))
private theorem fact502 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) × (ℕ → Bool))) :=
  have h1263 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1263
  have _h1262 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1263
    exact (inferInstance))
  have _h1264 : Nonempty (ℕ → Bool) := inferInstance
  propLogic79 _ _ _ _ _ fact501 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact503 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic44 _ _ _ fact502 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact504 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic44 _ _ _ fact503 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact505 : ¬(TopologyByExample.CSpace (ℕ → Bool)) :=
  propLogic12 _ _ _ fact1 fact500 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℕ → Bool)))
private theorem fact506 : ¬(TopologyByExample.BSpace (ℕ → Bool)) :=
  propLogic5 _ _ fact505 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → Bool)))
private theorem fact507 : ¬(TopologyByExample.BSpace ((ℕ) × (ℕ → Bool))) :=
  have h1276 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1276
  have _h1275 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1276
    exact (inferInstance))
  have _h1277 : Nonempty (ℕ → Bool) := inferInstance
  propLogic54 _ _ _ fact506 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact508 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic44 _ _ _ fact507 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact509 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic44 _ _ _ fact508 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact510 : ¬(TopologyByExample.CSpace ((ℕ) × (ℕ → Bool))) :=
  have h1285 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1285
  have _h1284 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1285
    exact (inferInstance))
  have _h1286 : Nonempty (ℕ → Bool) := inferInstance
  propLogic54 _ _ _ fact505 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact511 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic44 _ _ _ fact510 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact512 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic44 _ _ _ fact511 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact513 : TopologyByExample.CoreCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared01.fact131 fact17 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact514 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic57 _ _ _ Shared02.fact168 fact513 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact515 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic57 _ _ _ Shared03.fact183 fact514 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact516 : ¬(CompactSpace ((ℕ) × (ℕ → Bool))) :=
  have h1300 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1300
  have _h1299 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1300
    exact (inferInstance))
  have _h1301 : Nonempty (ℕ → Bool) := inferInstance
  propLogic52 _ _ _ Shared01.fact127 («conditional_rule.product-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact517 : ¬(CompactSpace (sp58)) :=
  propLogic44 _ _ _ fact516 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact518 : ¬(CompactSpace (sp36)) :=
  propLogic44 _ _ _ fact517 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact519 : LocallyCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared01.fact129 fact16 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact520 : LocallyCompactSpace (sp58) :=
  propLogic57 _ _ _ Shared02.fact167 fact519 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact521 : LocallyCompactSpace (sp36) :=
  propLogic57 _ _ _ Shared03.fact174 fact520 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact522 : PrespectralSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared01.fact130 fact23 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact523 : PrespectralSpace (sp58) :=
  propLogic57 _ _ _ Shared02.fact166 fact522 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact524 : PrespectralSpace (sp36) :=
  propLogic57 _ _ _ Shared03.fact182 fact523 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact525 : T2Space ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared01.fact134 fact25 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact526 : TopologyByExample.KCSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic4 _ _ fact525 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact527 : TopologyByExample.CoherentSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic4 _ _ fact526 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact528 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic57 _ _ _ Shared02.fact164 fact527 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact529 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic57 _ _ _ Shared03.fact180 fact528 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact530 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) × (ℕ → Bool))) :=
  have h1331 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1331
  have _h1330 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1331
    exact (inferInstance))
  have _h1332 : Nonempty (ℕ → Bool) := inferInstance
  propLogic54 _ _ _ fact32 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact531 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic44 _ _ _ fact530 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact532 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic44 _ _ _ fact531 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact533 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic46 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact534 : ¬(Finite (sp36)) :=
  propLogic46 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact535 : ¬(Countable ((ℕ) × (ℕ → Bool))) :=
  have h1344 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1344
  have _h1343 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1344
    exact (inferInstance))
  have _h1345 : Nonempty (ℕ → Bool) := inferInstance
  propLogic54 _ _ _ fact31 («conditional_rule.product-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact536 : ¬(Countable (sp58)) :=
  propLogic44 _ _ _ fact535 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact537 : ¬(Countable (sp36)) :=
  propLogic44 _ _ _ fact536 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact538 : FirstCountableTopology (ℕ → Bool) :=
  propLogic40 _ _ Shared01.fact189 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact539 : FirstCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared01.fact137 fact538 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact540 : FirstCountableTopology (sp58) :=
  propLogic57 _ _ _ Shared02.fact172 fact539 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact541 : FirstCountableTopology (sp36) :=
  propLogic57 _ _ _ Shared03.fact187 fact540 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact542 : SecondCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared01.fact140 fact30 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact543 : SecondCountableTopology (sp58) :=
  propLogic57 _ _ _ Shared02.fact175 fact542 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact544 : SecondCountableTopology (sp36) :=
  propLogic57 _ _ _ Shared03.fact186 fact543 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact545 : ¬(BaireSpace (sp58)) :=
  propLogic46 _ _ _ Shared02.fact161 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact546 : ¬(BaireSpace (sp36)) :=
  propLogic44 _ _ _ fact545 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact547 : T0Space ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared01.fact142 fact29 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact548 : T0Space (sp58) :=
  propLogic57 _ _ _ Shared02.fact176 fact547 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact549 : T0Space (sp36) :=
  propLogic57 _ _ _ Shared03.fact169 fact548 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact550 : TopologyByExample.TDSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared01.fact143 fact1 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact551 : TopologyByExample.TDSpace (sp58) :=
  propLogic57 _ _ _ Shared02.fact179 fact550 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact552 : ¬(T1Space (sp58)) :=
  propLogic46 _ _ _ Shared02.fact180 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact553 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic46 _ _ _ Shared02.fact173 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact554 : ¬(T2Space (sp58)) :=
  propLogic46 _ _ _ Shared02.fact181 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact555 : ¬(AlexandrovDiscrete ((ℕ) × (ℕ → Bool))) :=
  have h1386 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1386
  have _h1385 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1386
    exact (inferInstance))
  have _h1387 : Nonempty (ℕ → Bool) := inferInstance
  propLogic54 _ _ _ fact500 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact556 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic44 _ _ _ fact555 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact557 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic46 _ _ _ Shared02.fact183 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact558 : ¬(Finite (sp58)) :=
  propLogic46 _ _ _ Shared02.fact171 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact559 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1397 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1397
  have _h1396 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1397
    exact (inferInstance))
  have _h1398 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact170 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact560 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic44 _ _ _ fact559 («conditional_rule.sum-t-d» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact561 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1404 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1404
  have _h1403 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1404
    exact (inferInstance))
  have _h1405 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact190 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact562 : ¬(T1Space (sp42)) :=
  propLogic44 _ _ _ fact561 («conditional_rule.sum-t1» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact563 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1411 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1411
  have _h1410 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1411
    exact (inferInstance))
  have _h1412 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared01.fact113 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact564 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic44 _ _ _ fact563 («conditional_rule.sum-kc-space» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact565 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1418 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1418
  have _h1417 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1418
    exact (inferInstance))
  have _h1419 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact117 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact566 : ¬(T2Space (sp42)) :=
  propLogic44 _ _ _ fact565 («conditional_rule.sum-t2» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact567 : TopologyByExample.DSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared01.fact136 fact6 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact568 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact86 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact569 : TopologyByExample.DSpace (sp42) :=
  propLogic57 _ _ _ fact567 fact568 («conditional_rule.sum-d-space» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact570 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1431 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1431
  have _h1430 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1431
    exact (inferInstance))
  have _h1432 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact87 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact571 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic44 _ _ _ fact570 («conditional_rule.sum-well-filtered» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact572 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1438 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1438
  have _h1437 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1438
    exact (inferInstance))
  have _h1439 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact573 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic44 _ _ _ fact572 («conditional_rule.sum-sober» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact574 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1445 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1445
  have _h1444 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1445
    exact (inferInstance))
  have _h1446 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact84 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact575 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic44 _ _ _ fact574 («conditional_rule.sum-alexandrov» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1452 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1452
  have _h1451 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1452
    exact (inferInstance))
  have _h1453 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared01.fact115 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact577 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic44 _ _ _ fact576 («conditional_rule.sum-scott» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact578 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1459 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1459
  have _h1458 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1459
    exact (inferInstance))
  have _h1460 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact90 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact579 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic44 _ _ _ fact578 («conditional_rule.sum-b-space» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1466 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1466
  have _h1465 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1466
    exact (inferInstance))
  have _h1467 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact89 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact581 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic44 _ _ _ fact580 («conditional_rule.sum-c-space» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact582 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact105 Shared03.fact183 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact583 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic57 _ _ _ fact513 fact582 («conditional_rule.sum-core-compact» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact584 : ¬(CompactSpace (sp42)) :=
  propLogic46 _ _ _ fact516 («conditional_rule.sum-compact» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact585 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact104 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact586 : LocallyCompactSpace (sp42) :=
  propLogic57 _ _ _ fact519 fact585 («conditional_rule.sum-locally-compact» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact587 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact98 Shared03.fact182 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact588 : PrespectralSpace (sp42) :=
  propLogic57 _ _ _ fact522 fact587 («conditional_rule.sum-compact-open-basis» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact589 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact95 Shared03.fact179 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact590 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic4 _ _ fact589 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact591 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic57 _ _ _ fact527 fact590 («conditional_rule.sum-coherent» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact592 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic46 _ _ _ fact530 («conditional_rule.sum-noetherian» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact593 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1495 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1495
  have _h1494 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1495
    exact (inferInstance))
  have _h1496 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact119 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact594 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic44 _ _ _ fact593 («conditional_rule.sum-zero-dimensional» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact595 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1502 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1502
  have _h1501 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1502
    exact (inferInstance))
  have _h1503 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared01.fact110 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact596 : ¬(Finite (sp42)) :=
  propLogic44 _ _ _ fact595 («conditional_rule.sum-finite» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact597 : ¬(Countable (sp42)) :=
  propLogic46 _ _ _ fact535 («conditional_rule.sum-countable» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact598 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact112 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact599 : FirstCountableTopology (sp42) :=
  propLogic57 _ _ _ fact539 fact598 («conditional_rule.sum-first-countable» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact600 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact111 Shared03.fact186 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact601 : SecondCountableTopology (sp42) :=
  propLogic57 _ _ _ fact542 fact600 («conditional_rule.sum-second-countable» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact602 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have h1519 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1519
  have _h1518 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1519
    exact (inferInstance))
  have _h1520 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic55 _ _ _ _ _ _ _ Shared01.fact94 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact603 : ¬(BaireSpace (sp42)) :=
  propLogic44 _ _ _ fact602 («conditional_rule.sum-baire» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact604 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact116 Shared03.fact169 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact605 : T0Space (sp42) :=
  propLogic57 _ _ _ fact547 fact604 («conditional_rule.sum-t0» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact606 : TopologyByExample.TDSpace (sp60) :=
  propLogic40 _ _ fact550 («conditional_rule.closed-extension-t-d» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact607 : TopologyByExample.TDSpace (sp46) :=
  propLogic61 _ _ _ Shared01.fact114 fact606 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact608 : ¬(T1Space (sp60)) :=
  have h1535 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1535
  have h1534 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1535
    exact (inferInstance))
  let : Nonempty ℕ := h1534
  have h1536 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1536
  have _h1533 : Nonempty ((ℕ) × (ℕ → Bool)) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact609 : ¬(T1Space (sp46)) :=
  propLogic54 _ _ _ fact608 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact610 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have h1543 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1543
  have h1542 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1543
    exact (inferInstance))
  let : Nonempty ℕ := h1542
  have h1544 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1544
  have _h1541 : Nonempty ((ℕ) × (ℕ → Bool)) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact611 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic54 _ _ _ fact610 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact612 : ¬(T2Space (sp60)) :=
  have h1551 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1551
  have h1550 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1551
    exact (inferInstance))
  let : Nonempty ℕ := h1550
  have h1552 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1552
  have _h1549 : Nonempty ((ℕ) × (ℕ → Bool)) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact613 : ¬(T2Space (sp46)) :=
  propLogic54 _ _ _ fact612 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact614 : TopologyByExample.DSpace (sp60) :=
  propLogic40 _ _ fact567 («conditional_rule.closed-extension-d-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact615 : TopologyByExample.DSpace (sp46) :=
  propLogic61 _ _ _ Shared01.fact86 fact614 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact616 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic52 _ _ _ Shared01.fact87 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact617 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic52 _ _ _ Shared01.fact88 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact618 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic65 _ _ fact555 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact619 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic54 _ _ _ fact618 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact620 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic66 _ _ _ fact502 («conditional_rule.closed-extension-scott» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact621 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic54 _ _ _ fact620 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact622 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic43 _ _ fact507 («conditional_rule.closed-extension-b-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact623 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic54 _ _ _ fact622 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact624 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic43 _ _ fact510 («conditional_rule.closed-extension-c-space» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact625 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic54 _ _ _ fact624 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact626 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic40 _ _ fact513 («conditional_rule.closed-extension-core-compact» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact627 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic61 _ _ _ Shared01.fact105 fact626 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact628 : ¬(CompactSpace (sp60)) :=
  propLogic43 _ _ fact516 («conditional_rule.closed-extension-compact» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact629 : ¬(CompactSpace (sp46)) :=
  propLogic54 _ _ _ fact628 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact630 : LocallyCompactSpace (sp60) :=
  propLogic40 _ _ fact519 («conditional_rule.closed-extension-locally-compact» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact631 : LocallyCompactSpace (sp46) :=
  propLogic61 _ _ _ Shared01.fact104 fact630 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact632 : PrespectralSpace (sp60) :=
  propLogic40 _ _ fact522 («conditional_rule.closed-extension-compact-open-basis» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact633 : PrespectralSpace (sp46) :=
  propLogic61 _ _ _ Shared01.fact98 fact632 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact634 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic40 _ _ fact527 («conditional_rule.closed-extension-coherent» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact635 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic61 _ _ _ Shared01.fact96 fact634 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact636 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic43 _ _ fact530 («conditional_rule.closed-extension-noetherian» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact637 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic54 _ _ _ fact636 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact638 : ¬(ZeroDimensionalSpace (sp60)) :=
  have h1607 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1607
  have h1606 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1607
    exact (inferInstance))
  let : Nonempty ℕ := h1606
  have h1608 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1608
  have _h1605 : Nonempty ((ℕ) × (ℕ → Bool)) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact639 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic54 _ _ _ fact638 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact640 : ¬(Finite (ℕ → Bool)) :=
  propLogic10 _ _ fact31 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact641 : ¬(Finite ((ℕ) × (ℕ → Bool))) :=
  have h1617 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1617
  have _h1616 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1617
    exact (inferInstance))
  have _h1618 : Nonempty (ℕ → Bool) := inferInstance
  propLogic54 _ _ _ fact640 («conditional_rule.product-finite» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact642 : ¬(Finite (sp60)) :=
  propLogic43 _ _ fact641 («conditional_rule.closed-extension-finite» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact643 : ¬(Finite (sp46)) :=
  propLogic54 _ _ _ fact642 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact644 : ¬(Countable (sp60)) :=
  propLogic43 _ _ fact535 («conditional_rule.closed-extension-countable» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact645 : ¬(Countable (sp46)) :=
  propLogic54 _ _ _ fact644 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact646 : FirstCountableTopology (sp60) :=
  propLogic40 _ _ fact539 («conditional_rule.closed-extension-first-countable» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact647 : FirstCountableTopology (sp46) :=
  propLogic61 _ _ _ Shared01.fact112 fact646 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact648 : SecondCountableTopology (sp60) :=
  propLogic40 _ _ fact542 («conditional_rule.closed-extension-second-countable» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact649 : SecondCountableTopology (sp46) :=
  propLogic61 _ _ _ Shared01.fact111 fact648 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact650 : ¬(BaireSpace (sp46)) :=
  propLogic52 _ _ _ Shared01.fact94 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact651 : T0Space (sp60) :=
  propLogic40 _ _ fact547 («conditional_rule.closed-extension-t0» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact652 : T0Space (sp46) :=
  propLogic61 _ _ _ Shared01.fact116 fact651 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact653 : TopologyByExample.TDSpace (sp64) :=
  propLogic57 _ _ _ Shared01.fact114 fact550 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact654 : T1Space ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared01.fact135 fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact655 : T1Space (sp64) :=
  propLogic57 _ _ _ Shared01.fact85 fact654 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact656 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic46 _ _ _ Shared01.fact113 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact657 : ¬(T2Space (sp64)) :=
  propLogic46 _ _ _ Shared01.fact117 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact658 : TopologyByExample.DSpace (sp64) :=
  propLogic57 _ _ _ Shared01.fact86 fact567 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact659 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic46 _ _ _ Shared01.fact87 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact660 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic46 _ _ _ Shared01.fact88 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact661 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic46 _ _ _ Shared01.fact84 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact662 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic46 _ _ _ Shared01.fact115 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact663 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic46 _ _ _ Shared01.fact90 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact664 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic46 _ _ _ Shared01.fact89 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact665 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic57 _ _ _ Shared01.fact105 fact513 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact666 : ¬(CompactSpace (sp64)) :=
  propLogic44 _ _ _ fact516 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact667 : LocallyCompactSpace (sp64) :=
  propLogic57 _ _ _ Shared01.fact104 fact519 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact668 : PrespectralSpace (sp64) :=
  propLogic57 _ _ _ Shared01.fact98 fact522 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact669 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic57 _ _ _ Shared01.fact96 fact527 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact670 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic44 _ _ _ fact530 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact671 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic46 _ _ _ Shared01.fact119 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact672 : ¬(Finite (sp64)) :=
  propLogic46 _ _ _ Shared01.fact110 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact673 : ¬(Countable (sp64)) :=
  propLogic44 _ _ _ fact535 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact674 : FirstCountableTopology (sp64) :=
  propLogic57 _ _ _ Shared01.fact112 fact539 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact675 : SecondCountableTopology (sp64) :=
  propLogic57 _ _ _ Shared01.fact111 fact542 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact676 : ¬(BaireSpace (sp64)) :=
  propLogic46 _ _ _ Shared01.fact94 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact677 : T0Space (sp64) :=
  propLogic57 _ _ _ Shared01.fact116 fact547 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact678 : TopologyByExample.TDSpace (sp63) :=
  propLogic57 _ _ _ fact1 Shared02.fact179 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact679 : ¬(T1Space (sp63)) :=
  propLogic44 _ _ _ Shared02.fact180 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact680 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic44 _ _ _ Shared02.fact173 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact681 : ¬(T2Space (sp63)) :=
  propLogic44 _ _ _ Shared02.fact181 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact682 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic44 _ _ _ Shared02.fact170 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact683 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic44 _ _ _ Shared02.fact177 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact684 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic44 _ _ _ Shared02.fact178 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact685 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic46 _ _ _ fact500 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact686 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic46 _ _ _ fact501 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact687 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic46 _ _ _ fact506 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact688 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic46 _ _ _ fact505 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact689 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic57 _ _ _ fact17 Shared02.fact168 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact690 : CompactSpace (sp63) :=
  propLogic57 _ _ _ fact19 Shared02.fact165 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact691 : LocallyCompactSpace (sp63) :=
  propLogic57 _ _ _ fact16 Shared02.fact167 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact692 : PrespectralSpace (sp63) :=
  propLogic57 _ _ _ fact23 Shared02.fact166 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact693 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic57 _ _ _ fact27 Shared02.fact164 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact694 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic46 _ _ _ fact32 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact695 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic44 _ _ _ Shared02.fact183 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact696 : ¬(Finite (sp63)) :=
  propLogic46 _ _ _ fact640 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact697 : ¬(Countable (sp63)) :=
  propLogic46 _ _ _ fact31 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact698 : FirstCountableTopology (sp63) :=
  propLogic57 _ _ _ fact538 Shared02.fact172 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact699 : SecondCountableTopology (sp63) :=
  propLogic57 _ _ _ fact30 Shared02.fact175 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact700 : ¬(BaireSpace (sp63)) :=
  propLogic44 _ _ _ Shared02.fact161 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact701 : T0Space (sp63) :=
  propLogic57 _ _ _ fact29 Shared02.fact176 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact702 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic59 _ _ _ fact559 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact703 : ¬(T1Space (sp49)) :=
  propLogic59 _ _ _ fact561 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact704 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic59 _ _ _ fact563 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact705 : ¬(T2Space (sp49)) :=
  propLogic59 _ _ _ fact565 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact706 : TopologyByExample.DSpace (sp49) :=
  propLogic58 _ _ _ fact6 fact568 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact707 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic59 _ _ _ fact570 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact708 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic59 _ _ _ fact572 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact709 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic60 _ _ _ fact500 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact710 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic60 _ _ _ fact501 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact711 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic60 _ _ _ fact506 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact712 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic60 _ _ _ fact505 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact713 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic58 _ _ _ fact17 fact582 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact714 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact97 Shared03.fact181 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact715 : CompactSpace (sp49) :=
  propLogic58 _ _ _ fact19 fact714 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact716 : LocallyCompactSpace (sp49) :=
  propLogic58 _ _ _ fact16 fact585 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact717 : PrespectralSpace (sp49) :=
  propLogic58 _ _ _ fact23 fact587 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact718 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic58 _ _ _ fact27 fact590 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact719 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic60 _ _ _ fact32 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact720 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic59 _ _ _ fact593 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact721 : ¬(Finite (sp49)) :=
  propLogic60 _ _ _ fact640 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact722 : ¬(Countable (sp49)) :=
  propLogic60 _ _ _ fact31 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact723 : FirstCountableTopology (sp49) :=
  propLogic58 _ _ _ fact538 fact598 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact724 : SecondCountableTopology (sp49) :=
  propLogic58 _ _ _ fact30 fact600 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact725 : ¬(BaireSpace (sp49)) :=
  propLogic59 _ _ _ fact602 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact726 : T0Space (sp49) :=
  propLogic58 _ _ _ fact29 fact604 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact727 : TopologyByExample.TDSpace (sp66) :=
  propLogic57 _ _ _ fact1 Shared01.fact114 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact728 : TopologyByExample.TDSpace (sp52) :=
  propLogic40 _ _ fact727 («conditional_rule.open-extension-t-d» (X := (sp66)))
private theorem fact729 : ¬(T1Space (sp52)) :=
  have h1794 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1794
  have _h1793 : Nonempty (sp66) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact730 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have h1798 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1798
  have _h1797 : Nonempty (sp66) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact731 : ¬(T2Space (sp52)) :=
  have h1802 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1802
  have _h1801 : Nonempty (sp66) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact732 : TopologyByExample.DSpace (sp66) :=
  propLogic57 _ _ _ fact6 Shared01.fact86 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact733 : TopologyByExample.DSpace (sp52) :=
  propLogic40 _ _ fact732 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact734 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic44 _ _ _ Shared01.fact87 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact735 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic43 _ _ fact734 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact736 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic44 _ _ _ Shared01.fact88 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact737 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic43 _ _ fact736 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact738 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic46 _ _ _ fact500 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact739 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic43 _ _ fact738 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact740 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic46 _ _ _ fact501 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact741 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic43 _ _ fact740 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact742 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic46 _ _ _ fact506 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact743 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic43 _ _ fact742 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact744 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic46 _ _ _ fact505 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact745 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic43 _ _ fact744 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact746 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic57 _ _ _ fact17 Shared01.fact105 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact747 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic40 _ _ fact746 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact748 : CompactSpace (sp52) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact749 : LocallyCompactSpace (sp66) :=
  propLogic57 _ _ _ fact16 Shared01.fact104 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact750 : LocallyCompactSpace (sp52) :=
  propLogic40 _ _ fact749 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact751 : PrespectralSpace (sp66) :=
  propLogic57 _ _ _ fact23 Shared01.fact98 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact752 : PrespectralSpace (sp52) :=
  propLogic40 _ _ fact751 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact753 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic57 _ _ _ fact27 Shared01.fact96 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact754 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic40 _ _ fact753 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact755 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic46 _ _ _ fact32 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact756 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic43 _ _ fact755 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact757 : ¬(ZeroDimensionalSpace (sp52)) :=
  have h1856 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1856
  have _h1855 : Nonempty (sp66) := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact758 : ¬(Finite (sp66)) :=
  propLogic46 _ _ _ fact640 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact759 : ¬(Finite (sp52)) :=
  propLogic43 _ _ fact758 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact760 : ¬(Countable (sp66)) :=
  propLogic46 _ _ _ fact31 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact761 : ¬(Countable (sp52)) :=
  propLogic43 _ _ fact760 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact762 : FirstCountableTopology (sp66) :=
  propLogic57 _ _ _ fact538 Shared01.fact112 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact763 : FirstCountableTopology (sp52) :=
  propLogic40 _ _ fact762 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact764 : SecondCountableTopology (sp66) :=
  propLogic57 _ _ _ fact30 Shared01.fact111 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact765 : SecondCountableTopology (sp52) :=
  propLogic40 _ _ fact764 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact766 : ¬(BaireSpace (sp66)) :=
  propLogic44 _ _ _ Shared01.fact94 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact767 : ¬(BaireSpace (sp52)) :=
  propLogic43 _ _ fact766 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact768 : T0Space (sp66) :=
  propLogic57 _ _ _ fact29 Shared01.fact116 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact769 : T0Space (sp52) :=
  propLogic40 _ _ fact768 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact770 : T1Space (sp66) :=
  propLogic57 _ _ _ fact0 Shared01.fact85 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact771 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic44 _ _ _ Shared01.fact113 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact772 : ¬(T2Space (sp66)) :=
  propLogic44 _ _ _ Shared01.fact117 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact773 : CompactSpace (sp66) :=
  propLogic57 _ _ _ fact19 Shared01.fact97 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact774 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic44 _ _ _ Shared01.fact119 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℕ)))
private theorem fact775 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact776 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic52 _ _ _ fact775 («conditional_rule.sum-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact777 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic44 _ _ _ Shared03.fact98 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact778 : ¬(T1Space (sp1)) :=
  propLogic52 _ _ _ fact777 («conditional_rule.sum-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact779 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic44 _ _ _ Shared03.fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact780 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic52 _ _ _ fact779 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact781 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic44 _ _ _ Shared03.fact99 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact782 : ¬(T2Space (sp1)) :=
  propLogic52 _ _ _ fact781 («conditional_rule.sum-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact783 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic54 _ _ _ fact292 («conditional_rule.sum-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact784 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic54 _ _ _ fact294 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact785 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic54 _ _ _ fact296 («conditional_rule.sum-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact786 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic46 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact787 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic52 _ _ _ fact786 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact788 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic54 _ _ _ fact300 («conditional_rule.sum-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact789 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic57 _ _ _ Shared03.fact172 Shared03.fact66 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact790 : TopologyByExample.BSpace (sp1) :=
  propLogic61 _ _ _ fact789 fact304 («conditional_rule.sum-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact791 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic57 _ _ _ Shared03.fact173 Shared03.fact70 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact792 : TopologyByExample.CSpace (sp1) :=
  propLogic61 _ _ _ fact791 fact307 («conditional_rule.sum-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact793 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic57 _ _ _ Shared03.fact183 Shared03.fact78 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact794 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic61 _ _ _ fact793 fact310 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact795 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic44 _ _ _ Shared03.fact74 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact796 : ¬(CompactSpace (sp1)) :=
  propLogic52 _ _ _ fact795 («conditional_rule.sum-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact797 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic57 _ _ _ Shared03.fact174 Shared03.fact77 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact798 : LocallyCompactSpace (sp1) :=
  propLogic61 _ _ _ fact797 fact315 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact799 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic57 _ _ _ Shared03.fact182 Shared03.fact75 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact800 : PrespectralSpace (sp1) :=
  propLogic61 _ _ _ fact799 fact319 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact801 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic54 _ _ _ fact321 («conditional_rule.sum-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact802 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic44 _ _ _ Shared03.fact87 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact803 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic52 _ _ _ fact802 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact804 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic44 _ _ _ Shared03.fact85 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact805 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic52 _ _ _ fact804 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact806 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic44 _ _ _ Shared03.fact81 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact807 : ¬(Finite (sp1)) :=
  propLogic52 _ _ _ fact806 («conditional_rule.sum-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact808 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic57 _ _ _ Shared03.fact184 Shared03.fact79 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact809 : Countable (sp39) :=
  propLogic1 _ _ _ Shared01.fact66 Shared02.fact192 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact810 : Countable (sp22) :=
  propLogic58 _ _ _ Shared02.fact169 fact809 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact811 : Countable (sp1) :=
  propLogic61 _ _ _ fact808 fact810 («conditional_rule.sum-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact812 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic57 _ _ _ Shared03.fact187 Shared03.fact82 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact813 : FirstCountableTopology (sp1) :=
  propLogic61 _ _ _ fact812 fact332 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact814 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic57 _ _ _ Shared03.fact186 Shared03.fact92 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact815 : SecondCountableTopology (sp1) :=
  propLogic61 _ _ _ fact814 fact335 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact816 : ¬(BaireSpace (sp1)) :=
  propLogic54 _ _ _ fact337 («conditional_rule.sum-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact817 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic57 _ _ _ Shared03.fact169 Shared03.fact95 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact818 : T0Space (sp1) :=
  propLogic61 _ _ _ fact817 fact340 («conditional_rule.sum-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp22)))
private theorem fact819 : TopologyByExample.TDSpace (sp39) :=
  propLogic1 _ _ _ Shared01.fact76 Shared02.fact201 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact820 : TopologyByExample.TDSpace (sp22) :=
  propLogic58 _ _ _ Shared02.fact179 fact819 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact821 : TopologyByExample.TDSpace (sp9) :=
  propLogic57 _ _ _ Shared03.fact96 fact820 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact822 : ¬(T1Space (sp9)) :=
  propLogic46 _ _ _ Shared03.fact98 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact823 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic46 _ _ _ Shared03.fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact824 : ¬(T2Space (sp9)) :=
  propLogic46 _ _ _ Shared03.fact99 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact825 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic44 _ _ _ fact292 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact826 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic44 _ _ _ fact294 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact827 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic44 _ _ _ fact296 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact828 : AlexandrovDiscrete (sp39) :=
  propLogic1 _ _ _ Shared01.fact56 Shared02.fact184 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact829 : AlexandrovDiscrete (sp22) :=
  propLogic58 _ _ _ Shared02.fact159 fact828 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact830 : AlexandrovDiscrete (sp9) :=
  propLogic57 _ _ _ Shared03.fact65 fact829 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact831 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic44 _ _ _ fact300 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact832 : TopologyByExample.BSpace (sp9) :=
  propLogic57 _ _ _ Shared03.fact66 fact304 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact833 : TopologyByExample.CSpace (sp9) :=
  propLogic57 _ _ _ Shared03.fact70 fact307 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact834 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic57 _ _ _ Shared03.fact78 fact310 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact835 : ¬(CompactSpace (sp9)) :=
  propLogic46 _ _ _ Shared03.fact74 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact836 : LocallyCompactSpace (sp9) :=
  propLogic57 _ _ _ Shared03.fact77 fact315 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact837 : PrespectralSpace (sp9) :=
  propLogic57 _ _ _ Shared03.fact75 fact319 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact838 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic44 _ _ _ fact321 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact839 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic46 _ _ _ Shared03.fact87 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact840 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic46 _ _ _ Shared03.fact85 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact841 : ¬(Finite (sp9)) :=
  propLogic46 _ _ _ Shared03.fact81 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact842 : Countable (sp9) :=
  propLogic57 _ _ _ Shared03.fact79 fact810 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact843 : FirstCountableTopology (sp9) :=
  propLogic57 _ _ _ Shared03.fact82 fact332 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact844 : SecondCountableTopology (sp9) :=
  propLogic57 _ _ _ Shared03.fact92 fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact845 : ¬(BaireSpace (sp9)) :=
  propLogic44 _ _ _ fact337 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact846 : T0Space (sp9) :=
  propLogic57 _ _ _ Shared03.fact95 fact340 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp22)))
private theorem fact847 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact848 : ¬(T1Space (sp7)) :=
  propLogic46 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact849 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic46 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact850 : ¬(T2Space (sp7)) :=
  propLogic46 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact851 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic44 _ _ _ fact292 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact852 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic44 _ _ _ fact294 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact853 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic44 _ _ _ fact296 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact854 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic46 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact855 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic44 _ _ _ fact300 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact856 : TopologyByExample.BSpace (sp7) :=
  propLogic57 _ _ _ Shared03.fact172 fact304 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact857 : TopologyByExample.CSpace (sp7) :=
  propLogic57 _ _ _ Shared03.fact173 fact307 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact858 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic57 _ _ _ Shared03.fact183 fact310 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact859 : CompactSpace (sp7) :=
  propLogic57 _ _ _ Shared03.fact181 fact475 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact860 : LocallyCompactSpace (sp7) :=
  propLogic57 _ _ _ Shared03.fact174 fact315 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact861 : PrespectralSpace (sp7) :=
  propLogic57 _ _ _ Shared03.fact182 fact319 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact862 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic44 _ _ _ fact321 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact863 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic59 _ _ _ fact246 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact864 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic44 _ _ _ fact863 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact865 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic46 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact866 : ¬(Finite (sp7)) :=
  propLogic46 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact867 : Countable (sp7) :=
  propLogic57 _ _ _ Shared03.fact184 fact810 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact868 : FirstCountableTopology (sp7) :=
  propLogic57 _ _ _ Shared03.fact187 fact332 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact869 : SecondCountableTopology (sp7) :=
  propLogic57 _ _ _ Shared03.fact186 fact335 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact870 : ¬(BaireSpace (sp7)) :=
  propLogic44 _ _ _ fact337 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact871 : T0Space (sp7) :=
  propLogic57 _ _ _ Shared03.fact169 fact340 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact872 : ¬(T1Space (sp22)) :=
  propLogic60 _ _ _ Shared02.fact180 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact873 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic60 _ _ _ Shared02.fact173 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact874 : ¬(T2Space (sp22)) :=
  propLogic60 _ _ _ Shared02.fact181 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact875 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic60 _ _ _ Shared02.fact183 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact876 : ¬(Finite (sp22)) :=
  propLogic60 _ _ _ Shared02.fact171 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact877 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic59 _ _ _ fact559 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact878 : ¬(T1Space (sp29)) :=
  propLogic60 _ _ _ Shared01.fact77 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact879 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic60 _ _ _ Shared01.fact72 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact880 : ¬(T2Space (sp29)) :=
  propLogic60 _ _ _ Shared01.fact78 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact881 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic60 _ _ _ Shared01.fact67 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact882 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic60 _ _ _ Shared01.fact71 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact883 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic60 _ _ _ Shared01.fact75 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact884 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic59 _ _ _ fact574 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact885 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic60 _ _ _ Shared01.fact74 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact886 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic59 _ _ _ fact578 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact887 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic59 _ _ _ fact580 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact888 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic58 _ _ _ Shared01.fact63 fact582 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact889 : CompactSpace (sp29) :=
  propLogic58 _ _ _ Shared01.fact60 fact714 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact890 : LocallyCompactSpace (sp29) :=
  propLogic58 _ _ _ Shared01.fact62 fact585 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact891 : PrespectralSpace (sp29) :=
  propLogic58 _ _ _ Shared01.fact61 fact587 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact892 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic58 _ _ _ Shared01.fact59 fact590 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact893 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic60 _ _ _ Shared01.fact73 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact894 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic60 _ _ _ Shared01.fact80 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact895 : ¬(Finite (sp29)) :=
  propLogic60 _ _ _ Shared01.fact69 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact896 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ _ Shared01.fact91 Shared03.fact184 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact897 : Countable (sp29) :=
  propLogic58 _ _ _ Shared01.fact66 fact896 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact898 : FirstCountableTopology (sp29) :=
  propLogic58 _ _ _ Shared01.fact70 fact598 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact899 : SecondCountableTopology (sp29) :=
  propLogic58 _ _ _ Shared01.fact65 fact600 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact900 : ¬(BaireSpace (sp29)) :=
  propLogic59 _ _ _ fact602 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact901 : T0Space (sp29) :=
  propLogic58 _ _ _ Shared01.fact64 fact604 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact902 : TopologyByExample.TDSpace (sp53) :=
  propLogic61 _ _ _ Shared01.fact114 Shared01.fact76 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact903 : ¬(T1Space (sp53)) :=
  propLogic54 _ _ _ Shared01.fact77 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact904 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic54 _ _ _ Shared01.fact72 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact905 : ¬(T2Space (sp53)) :=
  propLogic54 _ _ _ Shared01.fact78 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact906 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic54 _ _ _ Shared01.fact67 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact907 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic54 _ _ _ Shared01.fact71 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact908 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic54 _ _ _ Shared01.fact75 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact909 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic52 _ _ _ Shared01.fact84 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact910 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic54 _ _ _ Shared01.fact74 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact911 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic52 _ _ _ Shared01.fact90 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact912 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic52 _ _ _ Shared01.fact89 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact913 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic61 _ _ _ Shared01.fact105 Shared01.fact63 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact914 : CompactSpace (sp53) :=
  propLogic61 _ _ _ Shared01.fact97 Shared01.fact60 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact915 : LocallyCompactSpace (sp53) :=
  propLogic61 _ _ _ Shared01.fact104 Shared01.fact62 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact916 : PrespectralSpace (sp53) :=
  propLogic61 _ _ _ Shared01.fact98 Shared01.fact61 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact917 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic61 _ _ _ Shared01.fact96 Shared01.fact59 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact918 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic54 _ _ _ Shared01.fact73 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact919 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic54 _ _ _ Shared01.fact80 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact920 : ¬(Finite (sp53)) :=
  propLogic54 _ _ _ Shared01.fact69 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact921 : Countable (sp53) :=
  propLogic61 _ _ _ Shared01.fact91 Shared01.fact66 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact922 : FirstCountableTopology (sp53) :=
  propLogic61 _ _ _ Shared01.fact112 Shared01.fact70 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact923 : SecondCountableTopology (sp53) :=
  propLogic61 _ _ _ Shared01.fact111 Shared01.fact65 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact924 : ¬(BaireSpace (sp53)) :=
  propLogic52 _ _ _ Shared01.fact94 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact925 : T0Space (sp53) :=
  propLogic61 _ _ _ Shared01.fact116 Shared01.fact64 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact926 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact927 : ¬(T1Space (sp25)) :=
  propLogic46 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact928 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic46 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact929 : ¬(T2Space (sp25)) :=
  propLogic46 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact930 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic44 _ _ _ Shared01.fact67 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact931 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic44 _ _ _ fact930 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact932 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic44 _ _ _ Shared01.fact71 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact933 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic44 _ _ _ fact932 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact934 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic44 _ _ _ Shared01.fact75 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact935 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic44 _ _ _ fact934 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact936 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic46 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact937 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic44 _ _ _ Shared01.fact74 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact938 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic44 _ _ _ fact937 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact939 : TopologyByExample.BSpace (sp45) :=
  propLogic57 _ _ _ Shared02.fact160 Shared01.fact57 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact940 : TopologyByExample.BSpace (sp25) :=
  propLogic57 _ _ _ Shared03.fact172 fact939 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact941 : TopologyByExample.CSpace (sp45) :=
  propLogic57 _ _ _ Shared02.fact162 fact235 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact942 : TopologyByExample.CSpace (sp25) :=
  propLogic57 _ _ _ Shared03.fact173 fact941 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact943 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic57 _ _ _ Shared02.fact168 Shared01.fact63 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact944 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic57 _ _ _ Shared03.fact183 fact943 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact945 : CompactSpace (sp45) :=
  propLogic57 _ _ _ Shared02.fact165 Shared01.fact60 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact946 : CompactSpace (sp25) :=
  propLogic57 _ _ _ Shared03.fact181 fact945 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact947 : LocallyCompactSpace (sp45) :=
  propLogic57 _ _ _ Shared02.fact167 Shared01.fact62 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact948 : LocallyCompactSpace (sp25) :=
  propLogic57 _ _ _ Shared03.fact174 fact947 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact949 : PrespectralSpace (sp45) :=
  propLogic57 _ _ _ Shared02.fact166 Shared01.fact61 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact950 : PrespectralSpace (sp25) :=
  propLogic57 _ _ _ Shared03.fact182 fact949 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact951 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic57 _ _ _ Shared02.fact164 Shared01.fact59 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact952 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic57 _ _ _ Shared03.fact180 fact951 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact953 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic44 _ _ _ Shared01.fact73 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact954 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic44 _ _ _ fact953 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact955 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic46 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact956 : ¬(Finite (sp25)) :=
  propLogic46 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact957 : Countable (sp45) :=
  propLogic57 _ _ _ Shared02.fact169 Shared01.fact66 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact958 : Countable (sp25) :=
  propLogic57 _ _ _ Shared03.fact184 fact957 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact959 : FirstCountableTopology (sp45) :=
  propLogic57 _ _ _ Shared02.fact172 Shared01.fact70 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact960 : FirstCountableTopology (sp25) :=
  propLogic57 _ _ _ Shared03.fact187 fact959 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact961 : SecondCountableTopology (sp45) :=
  propLogic57 _ _ _ Shared02.fact175 Shared01.fact65 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact962 : SecondCountableTopology (sp25) :=
  propLogic57 _ _ _ Shared03.fact186 fact961 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact963 : ¬(BaireSpace (sp45)) :=
  propLogic46 _ _ _ Shared02.fact161 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact964 : ¬(BaireSpace (sp25)) :=
  propLogic44 _ _ _ fact963 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact965 : T0Space (sp45) :=
  propLogic57 _ _ _ Shared02.fact176 Shared01.fact64 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact966 : T0Space (sp25) :=
  propLogic57 _ _ _ Shared03.fact169 fact965 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact967 : TopologyByExample.TDSpace (sp45) :=
  propLogic57 _ _ _ Shared02.fact179 Shared01.fact76 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact968 : ¬(T1Space (sp45)) :=
  propLogic44 _ _ _ Shared01.fact77 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact969 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic44 _ _ _ Shared01.fact72 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact970 : ¬(T2Space (sp45)) :=
  propLogic44 _ _ _ Shared01.fact78 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact971 : AlexandrovDiscrete (sp45) :=
  propLogic57 _ _ _ Shared02.fact159 Shared01.fact56 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact972 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic44 _ _ _ Shared01.fact80 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact973 : ¬(Finite (sp45)) :=
  propLogic44 _ _ _ Shared01.fact69 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact974 : TopologyByExample.TDSpace (sp67) :=
  propLogic57 _ _ _ fact1 Shared03.fact59 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact975 : T1Space (sp67) :=
  propLogic57 _ _ _ fact0 Shared03.fact40 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact976 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic44 _ _ _ Shared03.fact58 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact977 : ¬(T2Space (sp67)) :=
  propLogic44 _ _ _ Shared03.fact62 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact978 : TopologyByExample.DSpace (sp67) :=
  propLogic57 _ _ _ fact6 Shared03.fact41 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact979 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic44 _ _ _ Shared03.fact42 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact980 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic44 _ _ _ Shared03.fact43 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact981 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic46 _ _ _ fact500 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact982 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic46 _ _ _ fact501 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact983 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic46 _ _ _ fact506 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact984 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic46 _ _ _ fact505 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact985 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic57 _ _ _ fact17 Shared03.fact52 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact986 : CompactSpace (sp67) :=
  propLogic57 _ _ _ fact19 Shared03.fact49 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact987 : LocallyCompactSpace (sp67) :=
  propLogic57 _ _ _ fact16 Shared03.fact51 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact988 : PrespectralSpace (sp67) :=
  propLogic57 _ _ _ fact23 Shared03.fact50 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact989 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic57 _ _ _ fact27 Shared03.fact48 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact990 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic46 _ _ _ fact32 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact991 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic44 _ _ _ Shared03.fact64 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact992 : ¬(Finite (sp67)) :=
  propLogic46 _ _ _ fact640 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact993 : ¬(Countable (sp67)) :=
  propLogic46 _ _ _ fact31 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact994 : ¬(FirstCountableTopology (sp67)) :=
  propLogic44 _ _ _ Shared03.fact38 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact995 : ¬(SecondCountableTopology (sp67)) :=
  propLogic44 _ _ _ Shared03.fact56 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact996 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic40 _ _ Shared01.fact178 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact997 : BaireSpace (ℕ → Bool) :=
  propLogic4 _ _ fact996 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact998 : BaireSpace (sp67) :=
  propLogic57 _ _ _ fact997 Shared03.fact46 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact999 : T0Space (sp67) :=
  propLogic57 _ _ _ fact29 Shared03.fact61 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1000 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic43 _ _ fact42 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1001 : ¬(T1Space (sp8)) :=
  have h2347 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2348 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2347
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2348
  have h2346 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2347
    let h_nonempty := h2348
    exact (inferInstance))
  let : Nonempty (sp65) := h2346
  have _h2345 : Nonempty (sp18) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact1002 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have h2353 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2354 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2353
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2354
  have h2352 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2353
    let h_nonempty := h2354
    exact (inferInstance))
  let : Nonempty (sp65) := h2352
  have _h2351 : Nonempty (sp18) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact1003 : ¬(T2Space (sp8)) :=
  have h2359 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2360 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2359
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2360
  have h2358 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2359
    let h_nonempty := h2360
    exact (inferInstance))
  let : Nonempty (sp65) := h2358
  have _h2357 : Nonempty (sp18) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact1004 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic43 _ _ fact46 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1005 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic43 _ _ fact47 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1006 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic43 _ _ fact48 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1007 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic65 _ _ fact50 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1008 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic66 _ _ _ fact51 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1009 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic43 _ _ fact53 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1010 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic43 _ _ fact55 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1011 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic40 _ _ fact57 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1012 : CompactSpace (sp8) :=
  propLogic40 _ _ fact59 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1013 : LocallyCompactSpace (sp8) :=
  propLogic40 _ _ fact61 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1014 : PrespectralSpace (sp8) :=
  propLogic40 _ _ fact63 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1015 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic40 _ _ fact66 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1016 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic43 _ _ fact67 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1017 : ¬(ZeroDimensionalSpace (sp8)) :=
  have h2391 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2392 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2391
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2392
  have h2390 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2391
    let h_nonempty := h2392
    exact (inferInstance))
  let : Nonempty (sp65) := h2390
  have _h2389 : Nonempty (sp18) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact1018 : ¬(Finite (sp8)) :=
  propLogic43 _ _ fact69 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1019 : Countable (sp8) :=
  propLogic40 _ _ fact71 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1020 : ¬(FirstCountableTopology (sp8)) :=
  propLogic43 _ _ fact73 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1021 : ¬(SecondCountableTopology (sp8)) :=
  propLogic43 _ _ fact75 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1022 : BaireSpace (sp8) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1023 : T0Space (sp8) :=
  propLogic40 _ _ fact79 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1024 : TopologyByExample.TDSpace (sp23) :=
  propLogic40 _ _ fact80 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1025 : ¬(T1Space (sp23)) :=
  have h2411 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2412 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2411
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2412
  have h2410 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2411
    let h_nonempty := h2412
    exact (inferInstance))
  let : Nonempty (sp65) := h2410
  have _h2409 : Nonempty (sp38) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1026 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have h2417 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2418 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2417
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2418
  have h2416 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2417
    let h_nonempty := h2418
    exact (inferInstance))
  let : Nonempty (sp65) := h2416
  have _h2415 : Nonempty (sp38) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1027 : ¬(T2Space (sp23)) :=
  have h2423 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2424 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2423
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2424
  have h2422 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2423
    let h_nonempty := h2424
    exact (inferInstance))
  let : Nonempty (sp65) := h2422
  have _h2421 : Nonempty (sp38) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1028 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic43 _ _ fact84 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1029 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic43 _ _ fact85 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1030 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic43 _ _ fact86 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1031 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic65 _ _ fact87 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1032 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic66 _ _ _ fact88 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1033 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic43 _ _ fact89 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1034 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic43 _ _ fact90 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1035 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic40 _ _ fact91 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1036 : CompactSpace (sp23) :=
  propLogic40 _ _ fact92 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1037 : LocallyCompactSpace (sp23) :=
  propLogic40 _ _ fact93 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1038 : PrespectralSpace (sp23) :=
  propLogic40 _ _ fact94 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1039 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic40 _ _ fact95 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1040 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic43 _ _ fact96 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1041 : ¬(ZeroDimensionalSpace (sp23)) :=
  have h2455 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2456 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2455
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2456
  have h2454 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2455
    let h_nonempty := h2456
    exact (inferInstance))
  let : Nonempty (sp65) := h2454
  have _h2453 : Nonempty (sp38) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1042 : ¬(Finite (sp23)) :=
  propLogic43 _ _ fact98 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1043 : Countable (sp23) :=
  propLogic40 _ _ fact99 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1044 : ¬(FirstCountableTopology (sp23)) :=
  propLogic43 _ _ fact100 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1045 : ¬(SecondCountableTopology (sp23)) :=
  propLogic43 _ _ fact101 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1046 : BaireSpace (sp23) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1047 : T0Space (sp23) :=
  propLogic40 _ _ fact103 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1048 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic43 _ _ fact104 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact1049 : ¬(T1Space (sp2)) :=
  have h2474 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2474
  have _h2473 : Nonempty (sp15) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact1050 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have h2478 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2478
  have _h2477 : Nonempty (sp15) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1051 : ¬(T2Space (sp2)) :=
  have h2482 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2482
  have _h2481 : Nonempty (sp15) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1052 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic43 _ _ fact112 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1053 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic43 _ _ fact114 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1054 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic43 _ _ fact116 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1055 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic65 _ _ fact117 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1056 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic66 _ _ _ fact119 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1057 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic43 _ _ fact120 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1058 : TopologyByExample.CSpace (sp2) :=
  propLogic40 _ _ fact122 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1059 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic40 _ _ fact124 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1060 : ¬(CompactSpace (sp2)) :=
  propLogic43 _ _ fact125 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1061 : LocallyCompactSpace (sp2) :=
  propLogic40 _ _ fact127 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1062 : ¬(PrespectralSpace (sp2)) :=
  propLogic43 _ _ fact128 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1063 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic43 _ _ fact130 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1064 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic43 _ _ fact132 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1065 : ¬(ZeroDimensionalSpace (sp2)) :=
  have h2512 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2512
  have _h2511 : Nonempty (sp15) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1066 : ¬(Finite (sp2)) :=
  propLogic43 _ _ fact136 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1067 : ¬(Countable (sp2)) :=
  propLogic43 _ _ fact138 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1068 : FirstCountableTopology (sp2) :=
  propLogic40 _ _ fact140 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1069 : ¬(SecondCountableTopology (sp2)) :=
  propLogic43 _ _ fact142 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1070 : BaireSpace (sp2) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1071 : T0Space (sp2) :=
  propLogic40 _ _ fact145 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1072 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic60 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1073 : ¬(T1Space (sp16)) :=
  propLogic60 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1074 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic60 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1075 : ¬(T2Space (sp16)) :=
  propLogic60 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1076 : ¬(TopologyByExample.DSpace (sp37)) :=
  have h2537 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2538 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2537
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2538
  have _h2536 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2537
    let h_nonempty := h2538
    exact (inferInstance))
  have _h2539 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1077 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic59 _ _ _ fact1076 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1078 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  have h2545 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2546 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2545
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2546
  have _h2544 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2545
    let h_nonempty := h2546
    exact (inferInstance))
  have _h2547 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1079 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic59 _ _ _ fact1078 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1080 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  have h2553 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2554 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2553
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2554
  have _h2552 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2553
    let h_nonempty := h2554
    exact (inferInstance))
  have _h2555 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1081 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic59 _ _ _ fact1080 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1082 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic60 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1083 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  have h2563 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2564 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2563
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2564
  have _h2562 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2563
    let h_nonempty := h2564
    exact (inferInstance))
  have _h2565 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic79 _ _ _ _ _ Shared03.fact34 («conditional_rule.product-scott-transfers» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1084 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic59 _ _ _ fact1083 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1085 : ¬(TopologyByExample.BSpace (sp37)) :=
  have h2571 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2572 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2571
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2572
  have _h2570 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2571
    let h_nonempty := h2572
    exact (inferInstance))
  have _h2573 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact18 («conditional_rule.product-b-space» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1086 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic59 _ _ _ fact1085 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1087 : ¬(TopologyByExample.CSpace (sp37)) :=
  have h2579 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2580 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2579
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2580
  have _h2578 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2579
    let h_nonempty := h2580
    exact (inferInstance))
  have _h2581 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact17 («conditional_rule.product-c-space» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1088 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic59 _ _ _ fact1087 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1089 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic1 _ _ _ Shared00.fact35 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1090 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic58 _ _ _ Shared03.fact183 fact1089 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1091 : CompactSpace (sp37) :=
  propLogic1 _ _ _ Shared00.fact25 Shared03.fact25 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1092 : CompactSpace (sp16) :=
  propLogic58 _ _ _ Shared03.fact181 fact1091 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1093 : LocallyCompactSpace (sp37) :=
  propLogic1 _ _ _ Shared00.fact34 Shared03.fact20 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1094 : LocallyCompactSpace (sp16) :=
  propLogic58 _ _ _ Shared03.fact174 fact1093 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1095 : PrespectralSpace (sp37) :=
  propLogic1 _ _ _ Shared00.fact26 Shared03.fact19 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1096 : PrespectralSpace (sp16) :=
  propLogic58 _ _ _ Shared03.fact182 fact1095 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1097 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  have h2603 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2604 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2603
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2604
  have _h2602 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2603
    let h_nonempty := h2604
    exact (inferInstance))
  have _h2605 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1098 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic59 _ _ _ fact1097 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1099 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  have h2611 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2612 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2611
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2612
  have _h2610 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2611
    let h_nonempty := h2612
    exact (inferInstance))
  have _h2613 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact33 («conditional_rule.product-noetherian» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1100 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic59 _ _ _ fact1099 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1101 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic60 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1102 : ¬(Finite (sp16)) :=
  propLogic60 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1103 : ¬(Countable (sp37)) :=
  have h2623 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2624 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2623
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2624
  have _h2622 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2623
    let h_nonempty := h2624
    exact (inferInstance))
  have _h2625 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact27 («conditional_rule.product-countable» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1104 : ¬(Countable (sp16)) :=
  propLogic59 _ _ _ fact1103 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1105 : FirstCountableTopology (sp37) :=
  propLogic1 _ _ _ Shared00.fact41 Shared03.fact31 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1106 : FirstCountableTopology (sp16) :=
  propLogic58 _ _ _ Shared03.fact187 fact1105 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1107 : ¬(SecondCountableTopology (sp37)) :=
  have _h2634 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ Shared00.fact31 («conditional_rule.product-second-countable-first-factor» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1108 : ¬(SecondCountableTopology (sp16)) :=
  propLogic59 _ _ _ fact1107 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1109 : BaireSpace (sp37) :=
  have h2640 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2641 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2640
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2641
  have _h2639 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2640
    let h_nonempty := h2641
    exact (inferInstance))
  have _h2642 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared00.fact21 Shared03.fact20 Shared03.fact22 («conditional_rule.product-baire-transfers» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1110 : BaireSpace (sp16) :=
  propLogic58 _ _ _ Shared03.fact178 fact1109 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1111 : T0Space (sp37) :=
  propLogic1 _ _ _ Shared00.fact38 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1112 : T0Space (sp16) :=
  propLogic58 _ _ _ Shared03.fact169 fact1111 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact1113 : TopologyByExample.TDSpace (sp37) :=
  propLogic1 _ _ _ Shared00.fact45 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1114 : ¬(T1Space (sp37)) :=
  have h2653 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2654 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2653
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2654
  have _h2652 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2653
    let h_nonempty := h2654
    exact (inferInstance))
  have _h2655 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1115 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have h2659 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2660 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2659
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2660
  have _h2658 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2659
    let h_nonempty := h2660
    exact (inferInstance))
  have _h2661 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic63 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1116 : ¬(T2Space (sp37)) :=
  have h2665 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2666 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2665
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2666
  have _h2664 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2665
    let h_nonempty := h2666
    exact (inferInstance))
  have _h2667 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1117 : ¬(AlexandrovDiscrete (sp37)) :=
  have h2671 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2672 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2671
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2672
  have _h2670 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2671
    let h_nonempty := h2672
    exact (inferInstance))
  have _h2673 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact16 («conditional_rule.product-alexandrov» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1118 : ¬(ZeroDimensionalSpace (sp37)) :=
  have h2677 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2678 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2677
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2678
  have _h2676 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2677
    let h_nonempty := h2678
    exact (inferInstance))
  have _h2679 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact14 («conditional_rule.product-zero-dimensional» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1119 : ¬(Finite (sp37)) :=
  have h2683 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2684 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2683
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2684
  have _h2682 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2683
    let h_nonempty := h2684
    exact (inferInstance))
  have _h2685 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact29 («conditional_rule.product-finite» (X := (sp62)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1120 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic60 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1121 : ¬(T1Space (sp13)) :=
  propLogic60 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1122 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic60 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1123 : ¬(T2Space (sp13)) :=
  propLogic60 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1124 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic59 _ _ _ fact111 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1125 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic59 _ _ _ fact113 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1126 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic59 _ _ _ fact115 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1127 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic60 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1128 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic59 _ _ _ fact118 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1129 : TopologyByExample.BSpace (sp34) :=
  propLogic1 _ _ _ Shared00.fact20 Shared02.fact185 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1130 : TopologyByExample.BSpace (sp13) :=
  propLogic58 _ _ _ Shared03.fact172 fact1129 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1131 : TopologyByExample.CSpace (sp13) :=
  propLogic58 _ _ _ Shared03.fact173 fact121 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1132 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic58 _ _ _ Shared03.fact183 fact123 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1133 : CompactSpace (sp34) :=
  propLogic1 _ _ _ Shared00.fact25 Shared02.fact188 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1134 : CompactSpace (sp13) :=
  propLogic58 _ _ _ Shared03.fact181 fact1133 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1135 : LocallyCompactSpace (sp13) :=
  propLogic58 _ _ _ Shared03.fact174 fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1136 : PrespectralSpace (sp34) :=
  propLogic1 _ _ _ Shared00.fact26 Shared02.fact189 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1137 : PrespectralSpace (sp13) :=
  propLogic58 _ _ _ Shared03.fact182 fact1136 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1138 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic59 _ _ _ fact129 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1139 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic59 _ _ _ fact131 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1140 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic60 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1141 : ¬(Finite (sp13)) :=
  propLogic60 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1142 : ¬(Countable (sp13)) :=
  propLogic59 _ _ _ fact137 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1143 : FirstCountableTopology (sp13) :=
  propLogic58 _ _ _ Shared03.fact187 fact139 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1144 : ¬(SecondCountableTopology (sp13)) :=
  propLogic59 _ _ _ fact141 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1145 : BaireSpace (sp34) :=
  have h2740 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2741 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2740
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2741
  have _h2739 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2740
    let h_nonempty := h2741
    exact (inferInstance))
  have _h2742 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared00.fact21 Shared02.fact190 Shared02.fact205 («conditional_rule.product-baire-transfers» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1146 : BaireSpace (sp13) :=
  propLogic58 _ _ _ Shared03.fact178 fact1145 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1147 : T0Space (sp13) :=
  propLogic58 _ _ _ Shared03.fact169 fact144 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp34)))
private theorem fact1148 : TopologyByExample.TDSpace (sp34) :=
  propLogic1 _ _ _ Shared00.fact45 Shared02.fact201 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1149 : AlexandrovDiscrete (sp34) :=
  propLogic1 _ _ _ Shared00.fact19 Shared02.fact184 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp62)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1150 : ¬(TopologyByExample.TDSpace (sp40)) :=
  have h2753 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2754 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2753
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2754
  have _h2752 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2753
    let h_nonempty := h2754
    exact (inferInstance))
  have _h2755 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact170 («conditional_rule.product-t-d» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1151 : ¬(T1Space (sp40)) :=
  have h2759 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2760 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2759
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2760
  have _h2758 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2759
    let h_nonempty := h2760
    exact (inferInstance))
  have _h2761 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact46 («conditional_rule.product-t1» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1152 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have h2765 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2766 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2765
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2766
  have _h2764 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2765
    let h_nonempty := h2766
    exact (inferInstance))
  have _h2767 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared00.fact43 («conditional_rule.product-kc-space-factors» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1153 : ¬(T2Space (sp40)) :=
  have h2771 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2772 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2771
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2772
  have _h2770 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2771
    let h_nonempty := h2772
    exact (inferInstance))
  have _h2773 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact47 («conditional_rule.product-t2» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1154 : ¬(TopologyByExample.DSpace (sp40)) :=
  have h2777 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2778 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2777
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2778
  have _h2776 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2777
    let h_nonempty := h2778
    exact (inferInstance))
  have _h2779 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact37 («conditional_rule.product-d-space» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1155 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  have h2783 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2784 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2783
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2784
  have _h2782 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2783
    let h_nonempty := h2784
    exact (inferInstance))
  have _h2785 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact42 («conditional_rule.product-well-filtered-transfers» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1156 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  have h2789 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2790 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2789
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2790
  have _h2788 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2789
    let h_nonempty := h2790
    exact (inferInstance))
  have _h2791 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact44 («conditional_rule.product-sober» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1157 : ¬(AlexandrovDiscrete (sp40)) :=
  have h2795 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2796 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2795
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2796
  have _h2794 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2795
    let h_nonempty := h2796
    exact (inferInstance))
  have _h2797 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact171 («conditional_rule.product-alexandrov» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1158 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  have h2801 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2802 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2801
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2802
  have _h2800 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2801
    let h_nonempty := h2802
    exact (inferInstance))
  have _h2803 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared00.fact39 («conditional_rule.product-scott-transfers» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1159 : TopologyByExample.BSpace (sp40) :=
  propLogic1 _ _ _ Shared00.fact20 Shared03.fact172 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1160 : TopologyByExample.CSpace (sp40) :=
  propLogic1 _ _ _ Shared00.fact22 Shared03.fact173 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1161 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic1 _ _ _ Shared00.fact35 Shared03.fact183 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1162 : CompactSpace (sp40) :=
  propLogic1 _ _ _ Shared00.fact25 Shared03.fact181 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1163 : LocallyCompactSpace (sp40) :=
  propLogic1 _ _ _ Shared00.fact34 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1164 : PrespectralSpace (sp40) :=
  propLogic1 _ _ _ Shared00.fact26 Shared03.fact182 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1165 : TopologicalSpace.NoetherianSpace (sp40) :=
  propLogic1 _ _ _ Shared00.fact23 Shared03.fact179 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1166 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic4 _ _ fact1165 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp40)))
private theorem fact1167 : ¬(ZeroDimensionalSpace (sp40)) :=
  have h2823 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2824 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2823
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2824
  have _h2822 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2823
    let h_nonempty := h2824
    exact (inferInstance))
  have _h2825 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact48 («conditional_rule.product-zero-dimensional» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1168 : ¬(Finite (sp40)) :=
  have h2829 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2830 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2829
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2830
  have _h2828 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2829
    let h_nonempty := h2830
    exact (inferInstance))
  have _h2831 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact40 («conditional_rule.product-finite» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1169 : ¬(Countable (sp40)) :=
  have h2835 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2836 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2835
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2836
  have _h2834 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2835
    let h_nonempty := h2836
    exact (inferInstance))
  have _h2837 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared00.fact36 («conditional_rule.product-countable» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1170 : FirstCountableTopology (sp40) :=
  propLogic1 _ _ _ Shared00.fact41 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1171 : ¬(SecondCountableTopology (sp40)) :=
  have _h2842 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic48 _ _ Shared00.fact31 («conditional_rule.product-second-countable-first-factor» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1172 : BaireSpace (sp40) :=
  have h2846 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2847 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2846
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2847
  have _h2845 : Nonempty (sp62) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2846
    let h_nonempty := h2847
    exact (inferInstance))
  have _h2848 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared00.fact21 Shared03.fact174 Shared03.fact177 («conditional_rule.product-baire-transfers» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1173 : T0Space (sp40) :=
  propLogic1 _ _ _ Shared00.fact38 Shared03.fact169 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp62)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1174 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic43 _ _ fact218 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact1175 : ¬(T1Space (sp10)) :=
  have h2856 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2856
  have _h2855 : Nonempty (sp20) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp20)))
private theorem fact1176 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have h2860 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2860
  have _h2859 : Nonempty (sp20) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp20)))
private theorem fact1177 : ¬(T2Space (sp10)) :=
  have h2864 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2864
  have _h2863 : Nonempty (sp20) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp20)))
private theorem fact1178 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic43 _ _ fact226 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1179 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic43 _ _ fact228 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1180 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic43 _ _ fact230 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1181 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic65 _ _ fact231 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1182 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic66 _ _ _ fact233 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1183 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic43 _ _ fact234 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1184 : TopologyByExample.CSpace (sp10) :=
  propLogic40 _ _ fact237 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1185 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic40 _ _ fact239 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1186 : ¬(CompactSpace (sp10)) :=
  propLogic43 _ _ fact240 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1187 : LocallyCompactSpace (sp10) :=
  propLogic40 _ _ fact242 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1188 : ¬(PrespectralSpace (sp10)) :=
  propLogic43 _ _ fact243 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1189 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic43 _ _ fact245 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1190 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic43 _ _ fact247 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1191 : ¬(ZeroDimensionalSpace (sp10)) :=
  have h2894 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2894
  have _h2893 : Nonempty (sp20) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact1192 : ¬(Finite (sp10)) :=
  propLogic43 _ _ fact251 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1193 : ¬(Countable (sp10)) :=
  propLogic43 _ _ fact252 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1194 : FirstCountableTopology (sp10) :=
  propLogic40 _ _ fact254 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1195 : SecondCountableTopology (sp10) :=
  propLogic40 _ _ fact256 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1196 : BaireSpace (sp10) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1197 : T0Space (sp10) :=
  propLogic40 _ _ fact259 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1198 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic60 _ _ _ Shared01.fact279 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1199 : ¬(T1Space (sp14)) :=
  propLogic59 _ _ _ fact219 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1200 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic59 _ _ _ fact221 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1201 : ¬(T2Space (sp14)) :=
  propLogic59 _ _ _ fact223 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1202 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic59 _ _ _ fact225 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1203 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic59 _ _ _ fact227 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1204 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic59 _ _ _ fact229 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1205 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic60 _ _ _ Shared01.fact266 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1206 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic59 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1207 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic60 _ _ _ Shared01.fact268 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1208 : TopologyByExample.CSpace (sp14) :=
  propLogic58 _ _ _ Shared01.fact269 fact236 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1209 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic58 _ _ _ Shared01.fact277 fact238 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1210 : CompactSpace (sp14) :=
  propLogic58 _ _ _ Shared01.fact276 fact474 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1211 : LocallyCompactSpace (sp14) :=
  propLogic58 _ _ _ Shared01.fact270 fact241 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1212 : ¬(PrespectralSpace (sp14)) :=
  propLogic60 _ _ _ Shared01.fact267 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1213 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic59 _ _ _ fact244 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1214 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic59 _ _ _ fact246 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1215 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic59 _ _ _ fact248 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1216 : ¬(Finite (sp14)) :=
  propLogic59 _ _ _ fact250 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1217 : ¬(Countable (sp14)) :=
  propLogic60 _ _ _ Shared01.fact265 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1218 : FirstCountableTopology (sp14) :=
  propLogic58 _ _ _ Shared01.fact278 fact253 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1219 : SecondCountableTopology (sp14) :=
  propLogic58 _ _ _ Shared01.fact264 fact255 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1220 : BaireSpace (sp39) :=
  have h2955 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2956 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2955
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2956
  have _h2954 : Nonempty (sp65) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2955
    let h_nonempty := h2956
    exact (inferInstance))
  have _h2957 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared01.fact58 Shared02.fact190 Shared02.fact205 («conditional_rule.product-baire-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1221 : BaireSpace (sp14) :=
  propLogic58 _ _ _ Shared01.fact274 fact1220 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1222 : T0Space (sp14) :=
  propLogic58 _ _ _ Shared01.fact263 fact258 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp39)))
private theorem fact1223 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic60 _ _ _ Shared00.fact225 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1224 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic44 _ _ _ fact1223 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1225 : ¬(T1Space (sp3)) :=
  propLogic46 _ _ _ Shared03.fact98 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1226 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic46 _ _ _ Shared03.fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1227 : ¬(T2Space (sp3)) :=
  propLogic46 _ _ _ Shared03.fact99 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1228 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic59 _ _ _ fact225 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1229 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic44 _ _ _ fact1228 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1230 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic59 _ _ _ fact227 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1231 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic44 _ _ _ fact1230 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1232 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic59 _ _ _ fact229 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1233 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic44 _ _ _ fact1232 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1234 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic60 _ _ _ Shared00.fact211 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1235 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic44 _ _ _ fact1234 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1236 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic59 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1237 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic44 _ _ _ fact1236 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1238 : TopologyByExample.BSpace (sp17) :=
  propLogic58 _ _ _ Shared00.fact212 fact303 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1239 : TopologyByExample.BSpace (sp3) :=
  propLogic57 _ _ _ Shared03.fact66 fact1238 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1240 : TopologyByExample.CSpace (sp17) :=
  propLogic58 _ _ _ Shared00.fact213 fact236 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1241 : TopologyByExample.CSpace (sp3) :=
  propLogic57 _ _ _ Shared03.fact70 fact1240 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1242 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic58 _ _ _ Shared00.fact222 fact238 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1243 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic57 _ _ _ Shared03.fact78 fact1242 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1244 : ¬(CompactSpace (sp3)) :=
  propLogic46 _ _ _ Shared03.fact74 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1245 : LocallyCompactSpace (sp17) :=
  propLogic58 _ _ _ Shared00.fact214 fact241 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1246 : LocallyCompactSpace (sp3) :=
  propLogic57 _ _ _ Shared03.fact77 fact1245 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1247 : PrespectralSpace (sp17) :=
  propLogic58 _ _ _ Shared00.fact221 fact318 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1248 : PrespectralSpace (sp3) :=
  propLogic57 _ _ _ Shared03.fact75 fact1247 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1249 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic59 _ _ _ fact244 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1250 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic44 _ _ _ fact1249 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1251 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic46 _ _ _ Shared03.fact87 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1252 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic46 _ _ _ Shared03.fact85 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1253 : ¬(Finite (sp3)) :=
  propLogic46 _ _ _ Shared03.fact81 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1254 : ¬(Countable (sp17)) :=
  propLogic60 _ _ _ Shared00.fact210 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1255 : ¬(Countable (sp3)) :=
  propLogic44 _ _ _ fact1254 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1256 : FirstCountableTopology (sp17) :=
  propLogic58 _ _ _ Shared00.fact224 fact253 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1257 : FirstCountableTopology (sp3) :=
  propLogic57 _ _ _ Shared03.fact82 fact1256 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1258 : SecondCountableTopology (sp17) :=
  propLogic58 _ _ _ Shared00.fact209 fact255 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1259 : SecondCountableTopology (sp3) :=
  propLogic57 _ _ _ Shared03.fact92 fact1258 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1260 : BaireSpace (sp17) :=
  propLogic58 _ _ _ Shared00.fact218 fact1220 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1261 : BaireSpace (sp3) :=
  propLogic57 _ _ _ Shared03.fact68 fact1260 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1262 : T0Space (sp17) :=
  propLogic58 _ _ _ Shared00.fact208 fact258 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1263 : T0Space (sp3) :=
  propLogic57 _ _ _ Shared03.fact95 fact1262 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact1264 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic43 _ _ fact390 («conditional_rule.closed-extension-t-d» (X := (sp30)))
private theorem fact1265 : ¬(T1Space (sp12)) :=
  have h3048 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3048
  have _h3047 : Nonempty (sp30) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact1266 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have h3052 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3052
  have _h3051 : Nonempty (sp30) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact1267 : ¬(T2Space (sp12)) :=
  have h3056 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3056
  have _h3055 : Nonempty (sp30) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact1268 : TopologyByExample.DSpace (sp12) :=
  propLogic40 _ _ fact395 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1269 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic43 _ _ fact397 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1270 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic43 _ _ fact399 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1271 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic65 _ _ fact400 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1272 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic66 _ _ _ fact402 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1273 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic43 _ _ fact404 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1274 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic43 _ _ fact406 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1275 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic40 _ _ fact408 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1276 : CompactSpace (sp12) :=
  propLogic40 _ _ fact410 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1277 : LocallyCompactSpace (sp12) :=
  propLogic40 _ _ fact412 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1278 : PrespectralSpace (sp12) :=
  propLogic40 _ _ fact414 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1279 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic43 _ _ fact416 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1280 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic43 _ _ fact418 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1281 : ¬(ZeroDimensionalSpace (sp12)) :=
  have h3086 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3086
  have _h3085 : Nonempty (sp30) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1282 : ¬(Finite (sp12)) :=
  propLogic43 _ _ fact420 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1283 : ¬(Countable (sp12)) :=
  propLogic43 _ _ fact422 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1284 : FirstCountableTopology (sp12) :=
  propLogic40 _ _ fact424 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1285 : SecondCountableTopology (sp12) :=
  propLogic40 _ _ fact426 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1286 : BaireSpace (sp12) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1287 : T0Space (sp12) :=
  propLogic40 _ _ fact430 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1288 : TopologyByExample.TDSpace (sp33) :=
  propLogic40 _ _ fact431 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1289 : ¬(T1Space (sp33)) :=
  have h3105 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3105
  have h3104 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3105
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3104
  have h3106 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3106
  have _h3103 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1290 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have h3111 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3111
  have h3110 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3111
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3110
  have h3112 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3112
  have _h3109 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1291 : ¬(T2Space (sp33)) :=
  have h3117 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3117
  have h3116 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3117
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3116
  have h3118 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3118
  have _h3115 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1292 : TopologyByExample.DSpace (sp33) :=
  propLogic40 _ _ fact394 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1293 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic43 _ _ fact396 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1294 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic43 _ _ fact398 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1295 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic65 _ _ fact439 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1296 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic66 _ _ _ fact401 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1297 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic43 _ _ fact403 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1298 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic43 _ _ fact405 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1299 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic40 _ _ fact407 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1300 : CompactSpace (sp33) :=
  propLogic40 _ _ fact409 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1301 : LocallyCompactSpace (sp33) :=
  propLogic40 _ _ fact411 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1302 : PrespectralSpace (sp33) :=
  propLogic40 _ _ fact413 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1303 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic43 _ _ fact415 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1304 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic43 _ _ fact417 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1305 : ¬(ZeroDimensionalSpace (sp33)) :=
  have h3149 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3149
  have h3148 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3149
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3148
  have h3150 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3150
  have _h3147 : Nonempty (sp54) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1306 : ¬(Finite (sp33)) :=
  propLogic43 _ _ fact451 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1307 : ¬(Countable (sp33)) :=
  propLogic43 _ _ fact421 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1308 : FirstCountableTopology (sp33) :=
  propLogic40 _ _ fact423 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1309 : SecondCountableTopology (sp33) :=
  propLogic40 _ _ fact425 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1310 : BaireSpace (sp33) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1311 : T0Space (sp33) :=
  propLogic40 _ _ fact429 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1312 : ¬(TopologyByExample.TDSpace (sp44)) :=
  have _h3165 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h3166 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact170 («conditional_rule.product-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1313 : ¬(T1Space (sp44)) :=
  have _h3169 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h3170 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared03.fact190 («conditional_rule.product-t1» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1314 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h3173 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h3174 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact32 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1315 : ¬(T2Space (sp44)) :=
  have _h3177 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h3178 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact37 («conditional_rule.product-t2» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1316 : TopologyByExample.DSpace (sp44) :=
  propLogic1 _ _ _ Shared03.fact28 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1317 : TopologyByExample.SoberSpace (sp44) :=
  propLogic1 _ _ _ Shared03.fact21 Shared03.fact176 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1318 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic0 _ _ fact1317 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp44)))
private theorem fact1319 : ¬(AlexandrovDiscrete (sp44)) :=
  have _h3187 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h3188 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact16 («conditional_rule.product-alexandrov» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1320 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  have _h3191 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h3192 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic51 _ _ _ _ _ Shared03.fact34 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1321 : ¬(TopologyByExample.BSpace (sp44)) :=
  have _h3195 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h3196 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact18 («conditional_rule.product-b-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1322 : ¬(TopologyByExample.CSpace (sp44)) :=
  have _h3199 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h3200 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact17 («conditional_rule.product-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1323 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic1 _ _ _ Shared03.fact26 Shared03.fact183 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1324 : CompactSpace (sp44) :=
  propLogic1 _ _ _ Shared03.fact25 Shared03.fact181 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1325 : LocallyCompactSpace (sp44) :=
  propLogic1 _ _ _ Shared03.fact20 Shared03.fact174 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1326 : PrespectralSpace (sp44) :=
  propLogic1 _ _ _ Shared03.fact19 Shared03.fact182 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1327 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  have _h3211 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h3212 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic64 _ _ _ _ _ Shared03.fact24 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1328 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have _h3215 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h3216 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact33 («conditional_rule.product-noetherian» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1329 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h3219 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h3220 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact14 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1330 : ¬(Finite (sp44)) :=
  have _h3223 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h3224 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact29 («conditional_rule.product-finite» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1331 : ¬(Countable (sp44)) :=
  have _h3227 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h3228 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic52 _ _ _ Shared03.fact27 («conditional_rule.product-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1332 : FirstCountableTopology (sp44) :=
  propLogic1 _ _ _ Shared03.fact31 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1333 : SecondCountableTopology (sp44) :=
  propLogic1 _ _ _ Shared03.fact30 Shared03.fact186 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1334 : BaireSpace (sp44) :=
  have _h3235 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  have _h3236 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared03.fact23 Shared03.fact174 Shared03.fact177 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1335 : T0Space (sp44) :=
  propLogic1 _ _ _ Shared03.fact36 Shared03.fact169 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1336 : TopologyByExample.TDSpace (sp50) :=
  propLogic40 _ _ Shared03.fact35 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1337 : ¬(T1Space (sp50)) :=
  have _h3243 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1338 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3246 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1339 : ¬(T2Space (sp50)) :=
  have _h3249 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1340 : TopologyByExample.DSpace (sp50) :=
  propLogic40 _ _ Shared03.fact28 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1341 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic40 _ _ Shared03.fact22 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1342 : TopologyByExample.SoberSpace (sp50) :=
  propLogic40 _ _ Shared03.fact21 («conditional_rule.open-extension-sober» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1343 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic43 _ _ Shared03.fact16 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1344 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic43 _ _ Shared03.fact34 («conditional_rule.open-extension-scott» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1345 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic43 _ _ Shared03.fact18 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1346 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic43 _ _ Shared03.fact17 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1347 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic40 _ _ Shared03.fact26 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1348 : CompactSpace (sp50) :=
  propLogic45 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1349 : LocallyCompactSpace (sp50) :=
  propLogic40 _ _ Shared03.fact20 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1350 : PrespectralSpace (sp50) :=
  propLogic40 _ _ Shared03.fact19 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1351 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic43 _ _ Shared03.fact24 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1352 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic43 _ _ Shared03.fact33 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1353 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3278 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1354 : ¬(Finite (sp50)) :=
  propLogic43 _ _ Shared03.fact29 («conditional_rule.open-extension-finite» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1355 : ¬(Countable (sp50)) :=
  propLogic43 _ _ Shared03.fact27 («conditional_rule.open-extension-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1356 : FirstCountableTopology (sp50) :=
  propLogic40 _ _ Shared03.fact31 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1357 : SecondCountableTopology (sp50) :=
  propLogic40 _ _ Shared03.fact30 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1358 : BaireSpace (sp50) :=
  propLogic40 _ _ Shared03.fact23 («conditional_rule.open-extension-baire» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1359 : T0Space (sp50) :=
  propLogic40 _ _ Shared03.fact36 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1360 : ¬(T1Space (sp17)) :=
  propLogic60 _ _ _ Shared00.fact226 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1361 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic60 _ _ _ Shared00.fact228 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1362 : ¬(T2Space (sp17)) :=
  propLogic60 _ _ _ Shared00.fact231 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1363 : CompactSpace (sp17) :=
  propLogic58 _ _ _ Shared00.fact220 fact474 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1364 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic60 _ _ _ Shared00.fact229 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1365 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic60 _ _ _ Shared00.fact233 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1366 : ¬(Finite (sp17)) :=
  propLogic60 _ _ _ Shared00.fact223 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (sp39)))
private theorem fact1367 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1368 : ¬(T1Space (sp32)) :=
  propLogic46 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1369 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic46 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1370 : ¬(T2Space (sp32)) :=
  propLogic46 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1371 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic46 _ _ _ Shared01.fact214 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1372 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic44 _ _ _ fact1371 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1373 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic46 _ _ _ Shared01.fact221 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1374 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic44 _ _ _ fact1373 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1375 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic46 _ _ _ Shared01.fact222 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1376 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic44 _ _ _ fact1375 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1377 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic46 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1378 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic44 _ _ _ fact502 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1379 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic44 _ _ _ fact1378 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1380 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic44 _ _ _ fact507 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1381 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic44 _ _ _ fact1380 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1382 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic44 _ _ _ fact510 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1383 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic44 _ _ _ fact1382 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1384 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic57 _ _ _ Shared01.fact212 fact513 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1385 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic57 _ _ _ Shared03.fact183 fact1384 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1386 : ¬(CompactSpace (sp55)) :=
  propLogic44 _ _ _ fact516 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1387 : ¬(CompactSpace (sp32)) :=
  propLogic44 _ _ _ fact1386 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1388 : LocallyCompactSpace (sp55) :=
  propLogic57 _ _ _ Shared01.fact211 fact519 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1389 : LocallyCompactSpace (sp32) :=
  propLogic57 _ _ _ Shared03.fact174 fact1388 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1390 : PrespectralSpace (sp55) :=
  propLogic57 _ _ _ Shared01.fact210 fact522 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1391 : PrespectralSpace (sp32) :=
  propLogic57 _ _ _ Shared03.fact182 fact1390 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1392 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic57 _ _ _ Shared01.fact208 fact527 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1393 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic57 _ _ _ Shared03.fact180 fact1392 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1394 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic44 _ _ _ fact530 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1395 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic44 _ _ _ fact1394 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1396 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic46 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1397 : ¬(Finite (sp32)) :=
  propLogic46 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1398 : ¬(Countable (sp55)) :=
  propLogic44 _ _ _ fact535 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1399 : ¬(Countable (sp32)) :=
  propLogic44 _ _ _ fact1398 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1400 : FirstCountableTopology (sp55) :=
  propLogic57 _ _ _ Shared01.fact216 fact539 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1401 : FirstCountableTopology (sp32) :=
  propLogic57 _ _ _ Shared03.fact187 fact1400 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1402 : SecondCountableTopology (sp55) :=
  propLogic57 _ _ _ Shared01.fact219 fact542 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1403 : SecondCountableTopology (sp32) :=
  propLogic57 _ _ _ Shared03.fact186 fact1402 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1404 : TopologyByExample.WellFilteredSpace (ℕ → Bool) :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → Bool)))
private theorem fact1405 : BaireSpace ((ℕ) × (ℕ → Bool)) :=
  have h3386 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3386
  have _h3385 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3386
    exact (inferInstance))
  have _h3387 : Nonempty (ℕ → Bool) := inferInstance
  propLogic67 _ _ _ _ _ _ _ Shared01.fact125 fact16 fact1404 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact1406 : BaireSpace (sp55) :=
  propLogic57 _ _ _ Shared01.fact205 fact1405 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1407 : BaireSpace (sp32) :=
  propLogic57 _ _ _ Shared03.fact178 fact1406 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1408 : T0Space (sp55) :=
  propLogic57 _ _ _ Shared01.fact220 fact547 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1409 : T0Space (sp32) :=
  propLogic57 _ _ _ Shared03.fact169 fact1408 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp55)))
private theorem fact1410 : TopologyByExample.TDSpace (sp55) :=
  propLogic57 _ _ _ Shared01.fact223 fact550 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1411 : ¬(T1Space (sp55)) :=
  propLogic46 _ _ _ Shared01.fact224 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1412 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic46 _ _ _ Shared01.fact217 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1413 : ¬(T2Space (sp55)) :=
  propLogic46 _ _ _ Shared01.fact225 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1414 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic44 _ _ _ fact555 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1415 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic46 _ _ _ Shared01.fact227 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1416 : ¬(Finite (sp55)) :=
  propLogic46 _ _ _ Shared01.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1417 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic43 _ _ fact560 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1418 : ¬(T1Space (sp27)) :=
  have h3415 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3415
  have h3414 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3415
    exact (inferInstance))
  let : Nonempty ℕ := h3414
  have h3416 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3416
  have h3413 : Nonempty ((ℕ) × (ℕ → Bool)) := inferInstance
  let : Nonempty ((ℕ) × (ℕ → Bool)) := h3413
  have _h3412 : Nonempty (sp42) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1419 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have h3422 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3422
  have h3421 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3422
    exact (inferInstance))
  let : Nonempty ℕ := h3421
  have h3423 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3423
  have h3420 : Nonempty ((ℕ) × (ℕ → Bool)) := inferInstance
  let : Nonempty ((ℕ) × (ℕ → Bool)) := h3420
  have _h3419 : Nonempty (sp42) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1420 : ¬(T2Space (sp27)) :=
  have h3429 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3429
  have h3428 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3429
    exact (inferInstance))
  let : Nonempty ℕ := h3428
  have h3430 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3430
  have h3427 : Nonempty ((ℕ) × (ℕ → Bool)) := inferInstance
  let : Nonempty ((ℕ) × (ℕ → Bool)) := h3427
  have _h3426 : Nonempty (sp42) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1421 : TopologyByExample.DSpace (sp27) :=
  propLogic40 _ _ fact569 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1422 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic43 _ _ fact571 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1423 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic43 _ _ fact573 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1424 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic65 _ _ fact575 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1425 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic66 _ _ _ fact577 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1426 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic43 _ _ fact579 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1427 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic43 _ _ fact581 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1428 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic40 _ _ fact583 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1429 : ¬(CompactSpace (sp27)) :=
  propLogic43 _ _ fact584 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1430 : LocallyCompactSpace (sp27) :=
  propLogic40 _ _ fact586 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1431 : PrespectralSpace (sp27) :=
  propLogic40 _ _ fact588 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1432 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic40 _ _ fact591 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1433 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic43 _ _ fact592 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1434 : ¬(ZeroDimensionalSpace (sp27)) :=
  have h3462 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3462
  have h3461 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h3462
    exact (inferInstance))
  let : Nonempty ℕ := h3461
  have h3463 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3463
  have h3460 : Nonempty ((ℕ) × (ℕ → Bool)) := inferInstance
  let : Nonempty ((ℕ) × (ℕ → Bool)) := h3460
  have _h3459 : Nonempty (sp42) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1435 : ¬(Finite (sp27)) :=
  propLogic43 _ _ fact596 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1436 : ¬(Countable (sp27)) :=
  propLogic43 _ _ fact597 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1437 : FirstCountableTopology (sp27) :=
  propLogic40 _ _ fact599 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1438 : SecondCountableTopology (sp27) :=
  propLogic40 _ _ fact601 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1439 : BaireSpace (sp27) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1440 : T0Space (sp27) :=
  propLogic40 _ _ fact605 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1441 : TopologyByExample.TDSpace (sp48) :=
  propLogic40 _ _ fact653 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1442 : ¬(T1Space (sp48)) :=
  have h3482 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3482
  have h3481 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3482
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3481
  have _h3480 : Nonempty (sp64) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1443 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have h3487 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3487
  have h3486 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3487
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3486
  have _h3485 : Nonempty (sp64) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1444 : ¬(T2Space (sp48)) :=
  have h3492 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3492
  have h3491 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3492
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3491
  have _h3490 : Nonempty (sp64) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1445 : TopologyByExample.DSpace (sp48) :=
  propLogic40 _ _ fact658 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1446 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic43 _ _ fact659 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1447 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic43 _ _ fact660 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1448 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic65 _ _ fact661 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1449 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic66 _ _ _ fact662 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1450 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic43 _ _ fact663 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1451 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic43 _ _ fact664 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1452 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic40 _ _ fact665 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1453 : ¬(CompactSpace (sp48)) :=
  propLogic43 _ _ fact666 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1454 : LocallyCompactSpace (sp48) :=
  propLogic40 _ _ fact667 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1455 : PrespectralSpace (sp48) :=
  propLogic40 _ _ fact668 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1456 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic40 _ _ fact669 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1457 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic43 _ _ fact670 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1458 : ¬(ZeroDimensionalSpace (sp48)) :=
  have h3523 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3523
  have h3522 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3523
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3522
  have _h3521 : Nonempty (sp64) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1459 : ¬(Finite (sp48)) :=
  propLogic43 _ _ fact672 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1460 : ¬(Countable (sp48)) :=
  propLogic43 _ _ fact673 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1461 : FirstCountableTopology (sp48) :=
  propLogic40 _ _ fact674 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1462 : SecondCountableTopology (sp48) :=
  propLogic40 _ _ fact675 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1463 : BaireSpace (sp48) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1464 : T0Space (sp48) :=
  propLogic40 _ _ fact677 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1465 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1466 : ¬(T1Space (sp57)) :=
  propLogic46 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1467 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic46 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1468 : ¬(T2Space (sp57)) :=
  propLogic46 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1469 : TopologyByExample.DSpace (sp57) :=
  propLogic57 _ _ _ Shared03.fact175 fact567 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1470 : TopologyByExample.SoberSpace (ℕ → Bool) :=
  propLogic4 _ _ fact25 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → Bool)))
private theorem fact1471 : TopologyByExample.SoberSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared01.fact141 fact1470 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact1472 : TopologyByExample.WellFilteredSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic0 _ _ fact1471 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact1473 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic57 _ _ _ Shared03.fact177 fact1472 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1474 : TopologyByExample.SoberSpace (sp57) :=
  propLogic57 _ _ _ Shared03.fact176 fact1471 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1475 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic46 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1476 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic44 _ _ _ fact502 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1477 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic44 _ _ _ fact507 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1478 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic44 _ _ _ fact510 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1479 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic57 _ _ _ Shared03.fact183 fact513 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1480 : ¬(CompactSpace (sp57)) :=
  propLogic44 _ _ _ fact516 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1481 : LocallyCompactSpace (sp57) :=
  propLogic57 _ _ _ Shared03.fact174 fact519 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1482 : PrespectralSpace (sp57) :=
  propLogic57 _ _ _ Shared03.fact182 fact522 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1483 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic57 _ _ _ Shared03.fact180 fact527 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1484 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic44 _ _ _ fact530 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1485 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic46 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1486 : ¬(Finite (sp57)) :=
  propLogic46 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1487 : ¬(Countable (sp57)) :=
  propLogic44 _ _ _ fact535 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1488 : FirstCountableTopology (sp57) :=
  propLogic57 _ _ _ Shared03.fact187 fact539 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1489 : SecondCountableTopology (sp57) :=
  propLogic57 _ _ _ Shared03.fact186 fact542 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1490 : BaireSpace (sp57) :=
  propLogic57 _ _ _ Shared03.fact178 fact1405 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1491 : T0Space (sp57) :=
  propLogic57 _ _ _ Shared03.fact169 fact547 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((ℕ) × (ℕ → Bool))))
private theorem fact1492 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic40 _ _ fact1472 («conditional_rule.closed-extension-well-filtered» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact1493 : TopologyByExample.SoberSpace (sp60) :=
  propLogic40 _ _ fact1471 («conditional_rule.closed-extension-sober» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact1494 : BaireSpace (sp60) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := ((ℕ) × (ℕ → Bool))))
private theorem fact1495 : TopologyByExample.TDSpace (sp59) :=
  propLogic57 _ _ _ fact1 Shared01.fact223 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1496 : ¬(T1Space (sp59)) :=
  propLogic44 _ _ _ Shared01.fact224 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1497 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic44 _ _ _ Shared01.fact217 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1498 : ¬(T2Space (sp59)) :=
  propLogic44 _ _ _ Shared01.fact225 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1499 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic44 _ _ _ Shared01.fact214 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1500 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic44 _ _ _ Shared01.fact221 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1501 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic44 _ _ _ Shared01.fact222 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1502 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic46 _ _ _ fact500 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1503 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic46 _ _ _ fact501 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1504 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic46 _ _ _ fact506 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1505 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic46 _ _ _ fact505 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1506 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic57 _ _ _ fact17 Shared01.fact212 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1507 : CompactSpace (sp59) :=
  propLogic57 _ _ _ fact19 Shared01.fact209 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1508 : LocallyCompactSpace (sp59) :=
  propLogic57 _ _ _ fact16 Shared01.fact211 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1509 : PrespectralSpace (sp59) :=
  propLogic57 _ _ _ fact23 Shared01.fact210 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1510 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic57 _ _ _ fact27 Shared01.fact208 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1511 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic46 _ _ _ fact32 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1512 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic44 _ _ _ Shared01.fact227 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1513 : ¬(Finite (sp59)) :=
  propLogic46 _ _ _ fact640 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1514 : ¬(Countable (sp59)) :=
  propLogic46 _ _ _ fact31 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1515 : FirstCountableTopology (sp59) :=
  propLogic57 _ _ _ fact538 Shared01.fact216 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1516 : SecondCountableTopology (sp59) :=
  propLogic57 _ _ _ fact30 Shared01.fact219 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1517 : BaireSpace (sp59) :=
  propLogic57 _ _ _ fact997 Shared01.fact205 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1518 : T0Space (sp59) :=
  propLogic57 _ _ _ fact29 Shared01.fact220 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1519 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic43 _ _ fact702 («conditional_rule.closed-extension-t-d» (X := (sp49)))
private theorem fact1520 : ¬(T1Space (sp28)) :=
  have h3649 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3649
  have _h3648 : Nonempty (sp49) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1521 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have h3653 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3653
  have _h3652 : Nonempty (sp49) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1522 : ¬(T2Space (sp28)) :=
  have h3657 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3657
  have _h3656 : Nonempty (sp49) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1523 : TopologyByExample.DSpace (sp28) :=
  propLogic40 _ _ fact706 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1524 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic43 _ _ fact707 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1525 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic43 _ _ fact708 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1526 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic65 _ _ fact709 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1527 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic66 _ _ _ fact710 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1528 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic43 _ _ fact711 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1529 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic43 _ _ fact712 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1530 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic40 _ _ fact713 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1531 : CompactSpace (sp28) :=
  propLogic40 _ _ fact715 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1532 : LocallyCompactSpace (sp28) :=
  propLogic40 _ _ fact716 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1533 : PrespectralSpace (sp28) :=
  propLogic40 _ _ fact717 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1534 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic40 _ _ fact718 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1535 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic43 _ _ fact719 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1536 : ¬(ZeroDimensionalSpace (sp28)) :=
  have h3687 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3687
  have _h3686 : Nonempty (sp49) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1537 : ¬(Finite (sp28)) :=
  propLogic43 _ _ fact721 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1538 : ¬(Countable (sp28)) :=
  propLogic43 _ _ fact722 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1539 : FirstCountableTopology (sp28) :=
  propLogic40 _ _ fact723 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1540 : SecondCountableTopology (sp28) :=
  propLogic40 _ _ fact724 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1541 : BaireSpace (sp28) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1542 : T0Space (sp28) :=
  propLogic40 _ _ fact726 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1543 : TopologyByExample.TDSpace (sp51) :=
  propLogic40 _ _ fact727 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1544 : ¬(T1Space (sp51)) :=
  have h3705 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3705
  have _h3704 : Nonempty (sp66) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1545 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have h3709 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3709
  have _h3708 : Nonempty (sp66) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1546 : ¬(T2Space (sp51)) :=
  have h3713 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3713
  have _h3712 : Nonempty (sp66) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1547 : TopologyByExample.DSpace (sp51) :=
  propLogic40 _ _ fact732 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1548 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic43 _ _ fact734 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1549 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic43 _ _ fact736 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1550 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic65 _ _ fact738 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1551 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic66 _ _ _ fact740 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1552 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic43 _ _ fact742 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1553 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic43 _ _ fact744 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1554 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic40 _ _ fact746 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1555 : CompactSpace (sp51) :=
  propLogic40 _ _ fact773 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1556 : LocallyCompactSpace (sp51) :=
  propLogic40 _ _ fact749 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1557 : PrespectralSpace (sp51) :=
  propLogic40 _ _ fact751 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1558 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic40 _ _ fact753 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1559 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic43 _ _ fact755 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1560 : ¬(ZeroDimensionalSpace (sp51)) :=
  have h3743 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3743
  have _h3742 : Nonempty (sp66) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1561 : ¬(Finite (sp51)) :=
  propLogic43 _ _ fact758 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1562 : ¬(Countable (sp51)) :=
  propLogic43 _ _ fact760 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1563 : FirstCountableTopology (sp51) :=
  propLogic40 _ _ fact762 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1564 : SecondCountableTopology (sp51) :=
  propLogic40 _ _ fact764 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1565 : BaireSpace (sp51) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1566 : T0Space (sp51) :=
  propLogic40 _ _ fact768 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1567 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1568 : ¬(T1Space (sp61)) :=
  propLogic44 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1569 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1570 : ¬(T2Space (sp61)) :=
  propLogic44 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1571 : TopologyByExample.DSpace (sp61) :=
  propLogic57 _ _ _ fact6 Shared03.fact175 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1572 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic57 _ _ _ fact1404 Shared03.fact177 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1573 : TopologyByExample.SoberSpace (sp61) :=
  propLogic57 _ _ _ fact1470 Shared03.fact176 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1574 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic46 _ _ _ fact500 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1575 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic46 _ _ _ fact501 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1576 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic46 _ _ _ fact506 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1577 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic46 _ _ _ fact505 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1578 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic57 _ _ _ fact17 Shared03.fact183 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1579 : CompactSpace (sp61) :=
  propLogic57 _ _ _ fact19 Shared03.fact181 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1580 : LocallyCompactSpace (sp61) :=
  propLogic57 _ _ _ fact16 Shared03.fact174 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1581 : PrespectralSpace (sp61) :=
  propLogic57 _ _ _ fact23 Shared03.fact182 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1582 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic57 _ _ _ fact27 Shared03.fact180 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1583 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic46 _ _ _ fact32 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1584 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic44 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1585 : ¬(Finite (sp61)) :=
  propLogic46 _ _ _ fact640 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1586 : ¬(Countable (sp61)) :=
  propLogic46 _ _ _ fact31 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1587 : FirstCountableTopology (sp61) :=
  propLogic57 _ _ _ fact538 Shared03.fact187 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1588 : SecondCountableTopology (sp61) :=
  propLogic57 _ _ _ fact30 Shared03.fact186 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1589 : BaireSpace (sp61) :=
  propLogic57 _ _ _ fact997 Shared03.fact178 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1590 : T0Space (sp61) :=
  propLogic57 _ _ _ fact29 Shared03.fact169 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1591 : ZeroDimensionalSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared01.fact122 fact22 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
private theorem fact1592 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic60 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1593 : ¬(T1Space (sp6)) :=
  propLogic60 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1594 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic60 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1595 : ¬(T2Space (sp6)) :=
  propLogic60 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1596 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic59 _ _ _ fact225 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1597 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic59 _ _ _ fact1596 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1598 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic59 _ _ _ fact227 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1599 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic59 _ _ _ fact1598 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1600 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic59 _ _ _ fact229 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1601 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic59 _ _ _ fact1600 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1602 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic60 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1603 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic59 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1604 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic59 _ _ _ fact1603 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1605 : TopologyByExample.BSpace (sp21) :=
  propLogic58 _ _ _ Shared03.fact66 fact303 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1606 : TopologyByExample.BSpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact172 fact1605 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1607 : TopologyByExample.CSpace (sp21) :=
  propLogic58 _ _ _ Shared03.fact70 fact236 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1608 : TopologyByExample.CSpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact173 fact1607 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1609 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic58 _ _ _ Shared03.fact78 fact238 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1610 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact183 fact1609 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1611 : ¬(CompactSpace (sp21)) :=
  propLogic60 _ _ _ Shared03.fact74 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1612 : ¬(CompactSpace (sp6)) :=
  propLogic59 _ _ _ fact1611 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1613 : LocallyCompactSpace (sp21) :=
  propLogic58 _ _ _ Shared03.fact77 fact241 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1614 : LocallyCompactSpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact174 fact1613 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1615 : PrespectralSpace (sp21) :=
  propLogic58 _ _ _ Shared03.fact75 fact318 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1616 : PrespectralSpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact182 fact1615 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1617 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic59 _ _ _ fact244 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1618 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic59 _ _ _ fact1617 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1619 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic60 _ _ _ Shared03.fact87 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1620 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic59 _ _ _ fact1619 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1621 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic60 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1622 : ¬(Finite (sp6)) :=
  propLogic60 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1623 : Countable (sp21) :=
  propLogic58 _ _ _ Shared03.fact79 fact809 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1624 : Countable (sp6) :=
  propLogic58 _ _ _ Shared03.fact184 fact1623 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1625 : FirstCountableTopology (sp21) :=
  propLogic58 _ _ _ Shared03.fact82 fact253 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1626 : FirstCountableTopology (sp6) :=
  propLogic58 _ _ _ Shared03.fact187 fact1625 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1627 : SecondCountableTopology (sp21) :=
  propLogic58 _ _ _ Shared03.fact92 fact255 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1628 : SecondCountableTopology (sp6) :=
  propLogic58 _ _ _ Shared03.fact186 fact1627 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1629 : BaireSpace (sp21) :=
  propLogic58 _ _ _ Shared03.fact68 fact1220 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1630 : BaireSpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact178 fact1629 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1631 : T0Space (sp21) :=
  propLogic58 _ _ _ Shared03.fact95 fact258 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1632 : T0Space (sp6) :=
  propLogic58 _ _ _ Shared03.fact169 fact1631 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp21)))
private theorem fact1633 : TopologyByExample.TDSpace (sp21) :=
  propLogic58 _ _ _ Shared03.fact96 fact819 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1634 : ¬(T1Space (sp21)) :=
  propLogic60 _ _ _ Shared03.fact98 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1635 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic60 _ _ _ Shared03.fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1636 : ¬(T2Space (sp21)) :=
  propLogic60 _ _ _ Shared03.fact99 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1637 : AlexandrovDiscrete (sp21) :=
  propLogic58 _ _ _ Shared03.fact65 fact828 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1638 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic60 _ _ _ Shared03.fact85 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1639 : ¬(Finite (sp21)) :=
  propLogic60 _ _ _ Shared03.fact81 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp39)))
private theorem fact1640 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic60 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1641 : ¬(T1Space (sp19)) :=
  propLogic60 _ _ _ Shared03.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1642 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic60 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1643 : ¬(T2Space (sp19)) :=
  propLogic60 _ _ _ Shared03.fact191 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1644 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic59 _ _ _ fact225 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1645 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic59 _ _ _ fact227 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1646 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic59 _ _ _ fact229 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1647 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic60 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1648 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic59 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1649 : TopologyByExample.BSpace (sp19) :=
  propLogic58 _ _ _ Shared03.fact172 fact303 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1650 : TopologyByExample.CSpace (sp19) :=
  propLogic58 _ _ _ Shared03.fact173 fact236 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1651 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic58 _ _ _ Shared03.fact183 fact238 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1652 : CompactSpace (sp19) :=
  propLogic58 _ _ _ Shared03.fact181 fact474 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1653 : LocallyCompactSpace (sp19) :=
  propLogic58 _ _ _ Shared03.fact174 fact241 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1654 : PrespectralSpace (sp19) :=
  propLogic58 _ _ _ Shared03.fact182 fact318 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1655 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic59 _ _ _ fact244 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1656 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic59 _ _ _ fact246 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1657 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic60 _ _ _ Shared03.fact193 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1658 : ¬(Finite (sp19)) :=
  propLogic60 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1659 : Countable (sp19) :=
  propLogic58 _ _ _ Shared03.fact184 fact809 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1660 : FirstCountableTopology (sp19) :=
  propLogic58 _ _ _ Shared03.fact187 fact253 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1661 : SecondCountableTopology (sp19) :=
  propLogic58 _ _ _ Shared03.fact186 fact255 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1662 : BaireSpace (sp19) :=
  propLogic58 _ _ _ Shared03.fact178 fact1220 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1663 : T0Space (sp19) :=
  propLogic58 _ _ _ Shared03.fact169 fact258 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact1664 : TopologyByExample.TDSpace (sp31) :=
  propLogic40 _ _ fact902 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact1665 : ¬(T1Space (sp31)) :=
  have h3956 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3956
  have h3955 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3956
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3955
  have _h3954 : Nonempty (sp53) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1666 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have h3961 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3961
  have h3960 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3961
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3960
  have _h3959 : Nonempty (sp53) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1667 : ¬(T2Space (sp31)) :=
  have h3966 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3966
  have h3965 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3966
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3965
  have _h3964 : Nonempty (sp53) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1668 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic43 _ _ fact906 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1669 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic43 _ _ fact907 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1670 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic43 _ _ fact908 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1671 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic65 _ _ fact909 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1672 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic66 _ _ _ fact910 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1673 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic43 _ _ fact911 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1674 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic43 _ _ fact912 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1675 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic40 _ _ fact913 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1676 : CompactSpace (sp31) :=
  propLogic40 _ _ fact914 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1677 : LocallyCompactSpace (sp31) :=
  propLogic40 _ _ fact915 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1678 : PrespectralSpace (sp31) :=
  propLogic40 _ _ fact916 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1679 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic40 _ _ fact917 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1680 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic43 _ _ fact918 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1681 : ¬(ZeroDimensionalSpace (sp31)) :=
  have h3997 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3997
  have h3996 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3997
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3996
  have _h3995 : Nonempty (sp53) := inferInstance
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1682 : ¬(Finite (sp31)) :=
  propLogic43 _ _ fact920 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1683 : Countable (sp31) :=
  propLogic40 _ _ fact921 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1684 : FirstCountableTopology (sp31) :=
  propLogic40 _ _ fact922 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1685 : SecondCountableTopology (sp31) :=
  propLogic40 _ _ fact923 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1686 : BaireSpace (sp31) :=
  propLogic45 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1687 : T0Space (sp31) :=
  propLogic40 _ _ fact925 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1688 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1689 : ¬(T1Space (sp43)) :=
  propLogic44 _ _ _ Shared01.fact77 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1690 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic44 _ _ _ Shared01.fact72 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1691 : ¬(T2Space (sp43)) :=
  propLogic44 _ _ _ Shared01.fact78 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1692 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic44 _ _ _ Shared01.fact67 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1693 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic44 _ _ _ Shared01.fact71 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1694 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic44 _ _ _ Shared01.fact75 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1695 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic46 _ _ _ Shared03.fact171 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1696 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic44 _ _ _ Shared01.fact74 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1697 : TopologyByExample.BSpace (sp43) :=
  propLogic57 _ _ _ Shared03.fact172 Shared01.fact57 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1698 : TopologyByExample.CSpace (sp43) :=
  propLogic57 _ _ _ Shared03.fact173 fact235 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1699 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic57 _ _ _ Shared03.fact183 Shared01.fact63 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1700 : CompactSpace (sp43) :=
  propLogic57 _ _ _ Shared03.fact181 Shared01.fact60 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1701 : LocallyCompactSpace (sp43) :=
  propLogic57 _ _ _ Shared03.fact174 Shared01.fact62 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1702 : PrespectralSpace (sp43) :=
  propLogic57 _ _ _ Shared03.fact182 Shared01.fact61 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1703 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic57 _ _ _ Shared03.fact180 Shared01.fact59 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1704 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic44 _ _ _ Shared01.fact73 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1705 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic44 _ _ _ Shared01.fact80 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1706 : ¬(Finite (sp43)) :=
  propLogic44 _ _ _ Shared01.fact69 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1707 : Countable (sp43) :=
  propLogic57 _ _ _ Shared03.fact184 Shared01.fact66 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1708 : FirstCountableTopology (sp43) :=
  propLogic57 _ _ _ Shared03.fact187 Shared01.fact70 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1709 : SecondCountableTopology (sp43) :=
  propLogic57 _ _ _ Shared03.fact186 Shared01.fact65 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1710 : BaireSpace (sp43) :=
  propLogic57 _ _ _ Shared03.fact178 Shared01.fact58 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1711 : T0Space (sp43) :=
  propLogic57 _ _ _ Shared03.fact169 Shared01.fact64 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
-- 11001000000111110000000: sum(cantor-set, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact2, fact3, fact4, fact5, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact18, fact20, fact21, fact24, fact28, fact33, fact34, fact35, fact36, fact37, fact38, fact39⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (63507 : Nat).testBit i.val) :=
  Core.mk_realises 63507 (dec_true fact2) (dec_true fact3) (dec_false fact4) (dec_false fact5) (dec_true fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_true fact18) (dec_true fact20) (dec_true fact21) (dec_true fact24) (dec_true fact28) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63507 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact40, realises118⟩
-- 00000000000111110001000: sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact50, fact51, fact53, fact55, fact57, fact59, fact61, fact63, fact66, fact67, fact68, fact69, fact71, fact73, fact75, fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (587776 : Nat).testBit i.val) :=
  Core.mk_realises 587776 (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact50) (dec_false fact51) (dec_false fact53) (dec_false fact55) (dec_true fact57) (dec_true fact59) (dec_true fact61) (dec_true fact63) (dec_true fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_true fact71) (dec_false fact73) (dec_false fact75) (dec_false fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587776 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact79, realises200⟩
-- 10000000000111110001000: sum(closed-ray-bounded-rationals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness201 : (TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises201 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (587777 : Nat).testBit i.val) :=
  Core.mk_realises 587777 (dec_true fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact91) (dec_true fact92) (dec_true fact93) (dec_true fact94) (dec_true fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow201 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587777 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact103, realises201⟩
-- 00000000001101000000100: sum(real-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness233 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact104, fact106, fact108, fact110, fact112, fact114, fact116, fact117, fact119, fact120, fact122, fact124, fact125, fact127, fact128, fact130, fact132, fact134, fact136, fact138, fact140, fact142, fact143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises233 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1059840 : Nat).testBit i.val) :=
  Core.mk_realises 1059840 (dec_false fact104) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact117) (dec_false fact119) (dec_false fact120) (dec_true fact122) (dec_true fact124) (dec_false fact125) (dec_true fact127) (dec_false fact128) (dec_false fact130) (dec_false fact132) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_true fact140) (dec_false fact142) (dec_false fact143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow233 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1059840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact145, realises233⟩
-- 00000000001111000000100: open-extension(sum(real-scott, product(closed-ray-omega-one, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness241 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises241 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1063936 : Nat).testBit i.val) :=
  Core.mk_realises 1063936 (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_true fact157) (dec_true fact158) (dec_true fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow241 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1063936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact169, realises241⟩
-- 00000000011111111000100: sum(nat-top-scott, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness318 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact170, fact171, fact172, fact173, fact175, fact177, fact179, fact180, fact182, fact184, fact186, fact188, fact190, fact192, fact194, fact197, fact198, fact199, fact200, fact202, fact204, fact206, fact208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises318 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1179136 : Nat).testBit i.val) :=
  Core.mk_realises 1179136 (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact175) (dec_false fact177) (dec_false fact179) (dec_false fact180) (dec_false fact182) (dec_true fact184) (dec_true fact186) (dec_true fact188) (dec_true fact190) (dec_true fact192) (dec_true fact194) (dec_true fact197) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_false fact202) (dec_true fact204) (dec_false fact206) (dec_false fact208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow318 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact210, realises318⟩
-- 10000001011111111000100: product(closed-ray-omega-one, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness319 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) := ⟨fact211, fact212, fact213, fact214, fact174, fact176, fact178, fact215, fact181, fact183, fact185, fact187, fact189, fact191, fact193, fact196, fact195, fact216, fact217, fact201, fact203, fact205, fact207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises319 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1179265 : Nat).testBit i.val) :=
  Core.mk_realises 1179265 (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact174) (dec_false fact176) (dec_false fact178) (dec_true fact215) (dec_false fact181) (dec_true fact183) (dec_true fact185) (dec_true fact187) (dec_true fact189) (dec_true fact191) (dec_true fact193) (dec_true fact196) (dec_true fact195) (dec_false fact216) (dec_false fact217) (dec_false fact201) (dec_true fact203) (dec_false fact205) (dec_false fact207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow319 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179265 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)), inferInstance, fact209, realises319⟩
-- 00000000001101000000110: sum(real-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness345 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact218, fact220, fact222, fact224, fact226, fact228, fact230, fact231, fact233, fact234, fact237, fact239, fact240, fact242, fact243, fact245, fact247, fact249, fact251, fact252, fact254, fact256, fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises345 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3156992 : Nat).testBit i.val) :=
  Core.mk_realises 3156992 (dec_false fact218) (dec_false fact220) (dec_false fact222) (dec_false fact224) (dec_false fact226) (dec_false fact228) (dec_false fact230) (dec_false fact231) (dec_false fact233) (dec_false fact234) (dec_true fact237) (dec_true fact239) (dec_false fact240) (dec_true fact242) (dec_false fact243) (dec_false fact245) (dec_false fact247) (dec_false fact249) (dec_false fact251) (dec_false fact252) (dec_true fact254) (dec_true fact256) (dec_false fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow345 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3156992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact259, realises345⟩
-- 00000000001111000000110: open-extension(sum(real-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness353 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises353 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3161088 : Nat).testBit i.val) :=
  Core.mk_realises 3161088 (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_true fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_true fact281) (dec_false fact282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow353 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact283, realises353⟩
-- 00000000011101100000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness361 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact285, fact287, fact289, fact291, fact293, fact295, fact297, fact299, fact301, fact305, fact308, fact311, fact313, fact316, fact320, fact322, fact324, fact326, fact328, fact330, fact333, fact336, fact338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises361 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3173888 : Nat).testBit i.val) :=
  Core.mk_realises 3173888 (dec_false fact285) (dec_false fact287) (dec_false fact289) (dec_false fact291) (dec_false fact293) (dec_false fact295) (dec_false fact297) (dec_false fact299) (dec_false fact301) (dec_true fact305) (dec_true fact308) (dec_true fact311) (dec_false fact313) (dec_true fact316) (dec_true fact320) (dec_false fact322) (dec_false fact324) (dec_false fact326) (dec_false fact328) (dec_false fact330) (dec_true fact333) (dec_true fact336) (dec_false fact338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow361 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3173888 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact341, realises361⟩
-- 00000000000111100000110: sum(nat-top-scott, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness363 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact342, fact343, fact344, fact345, fact347, fact349, fact351, fact352, fact354, fact356, fact358, fact360, fact362, fact364, fact366, fact368, fact370, fact371, fact372, fact374, fact376, fact378, fact380⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises363 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3176448 : Nat).testBit i.val) :=
  Core.mk_realises 3176448 (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact347) (dec_false fact349) (dec_false fact351) (dec_false fact352) (dec_false fact354) (dec_false fact356) (dec_false fact358) (dec_true fact360) (dec_true fact362) (dec_true fact364) (dec_true fact366) (dec_false fact368) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact374) (dec_true fact376) (dec_true fact378) (dec_false fact380)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow363 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact382, realises363⟩
-- 10000000000111100000110: product(cantor-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness364 : (TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) := ⟨fact383, fact384, fact385, fact386, fact346, fact348, fact350, fact387, fact353, fact355, fact357, fact359, fact361, fact363, fact365, fact367, fact369, fact388, fact389, fact373, fact375, fact377, fact379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises364 : Core.studyRow ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3176449 : Nat).testBit i.val) :=
  Core.mk_realises 3176449 (dec_true fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact346) (dec_false fact348) (dec_false fact350) (dec_false fact387) (dec_false fact353) (dec_false fact355) (dec_false fact357) (dec_true fact359) (dec_true fact361) (dec_true fact363) (dec_true fact365) (dec_false fact367) (dec_false fact369) (dec_false fact388) (dec_false fact389) (dec_false fact373) (dec_true fact375) (dec_true fact377) (dec_false fact379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow364 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176449 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)), inferInstance, fact381, realises364⟩
-- 00001000000111100000110: sum(nat-top-scott, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness365 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact390, fact391, fact392, fact393, fact395, fact397, fact399, fact400, fact402, fact404, fact406, fact408, fact410, fact412, fact414, fact416, fact418, fact419, fact420, fact422, fact424, fact426, fact428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises365 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3176464 : Nat).testBit i.val) :=
  Core.mk_realises 3176464 (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_true fact395) (dec_false fact397) (dec_false fact399) (dec_false fact400) (dec_false fact402) (dec_false fact404) (dec_false fact406) (dec_true fact408) (dec_true fact410) (dec_true fact412) (dec_true fact414) (dec_false fact416) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact422) (dec_true fact424) (dec_true fact426) (dec_false fact428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow365 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176464 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact430, realises365⟩
-- 10001000000111100000110: open-extension(product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness366 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact452, fact453, fact454, fact455, fact456⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises366 : Core.studyRow (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3176465 : Nat).testBit i.val) :=
  Core.mk_realises 3176465 (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_false fact437) (dec_false fact438) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_true fact444) (dec_true fact445) (dec_true fact446) (dec_true fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact452) (dec_false fact453) (dec_true fact454) (dec_true fact455) (dec_false fact456)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow366 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176465 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact457, realises366⟩
-- 11001000000111100000110: product(cofinite-naturals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness367 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact431, fact458, fact459, fact460, fact394, fact396, fact398, fact439, fact401, fact403, fact405, fact407, fact409, fact411, fact413, fact415, fact417, fact461, fact451, fact421, fact423, fact425, fact427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises367 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3176467 : Nat).testBit i.val) :=
  Core.mk_realises 3176467 (dec_true fact431) (dec_true fact458) (dec_false fact459) (dec_false fact460) (dec_true fact394) (dec_false fact396) (dec_false fact398) (dec_false fact439) (dec_false fact401) (dec_false fact403) (dec_false fact405) (dec_true fact407) (dec_true fact409) (dec_true fact411) (dec_true fact413) (dec_false fact415) (dec_false fact417) (dec_false fact461) (dec_false fact451) (dec_false fact421) (dec_true fact423) (dec_true fact425) (dec_false fact427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow367 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176467 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact429, realises367⟩
-- 00000000011111100000110: sum(power-nat-scott, sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness369 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises369 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3177984 : Nat).testBit i.val) :=
  Core.mk_realises 3177984 (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_true fact471) (dec_true fact472) (dec_true fact473) (dec_true fact476) (dec_true fact477) (dec_true fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_true fact484) (dec_true fact485) (dec_false fact486)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow369 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3177984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact487, realises369⟩
-- 00000000000101110000110: sum(nat-top-scott, sum(nat-upper-alexandrov, product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness403 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) := ⟨fact488, fact489, fact490, fact491, fact493, fact495, fact497, fact498, fact504, fact509, fact512, fact515, fact518, fact521, fact524, fact529, fact532, fact533, fact534, fact537, fact541, fact544, fact546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises403 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (3205120 : Nat).testBit i.val) :=
  Core.mk_realises 3205120 (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact493) (dec_false fact495) (dec_false fact497) (dec_false fact498) (dec_false fact504) (dec_false fact509) (dec_false fact512) (dec_true fact515) (dec_false fact518) (dec_true fact521) (dec_true fact524) (dec_true fact529) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact537) (dec_true fact541) (dec_true fact544) (dec_false fact546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow403 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))), inferInstance, fact549, realises403⟩
-- 10000000000101110000110: sum(nat-upper-alexandrov, product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness404 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) := ⟨fact551, fact552, fact553, fact554, fact492, fact494, fact496, fact556, fact503, fact508, fact511, fact514, fact517, fact520, fact523, fact528, fact531, fact557, fact558, fact536, fact540, fact543, fact545⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises404 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))) = (fun i ↦ (3205121 : Nat).testBit i.val) :=
  Core.mk_realises 3205121 (dec_true fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact492) (dec_false fact494) (dec_false fact496) (dec_false fact556) (dec_false fact503) (dec_false fact508) (dec_false fact511) (dec_true fact514) (dec_false fact517) (dec_true fact520) (dec_true fact523) (dec_true fact528) (dec_false fact531) (dec_false fact557) (dec_false fact558) (dec_false fact536) (dec_true fact540) (dec_true fact543) (dec_false fact545)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow404 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205121 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))), inferInstance, fact548, realises404⟩
-- 00001000000101110000110: sum(product(discrete-naturals, cantor-set), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness405 : (¬(TopologyByExample.TDSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact560, fact562, fact564, fact566, fact569, fact571, fact573, fact575, fact577, fact579, fact581, fact583, fact584, fact586, fact588, fact591, fact592, fact594, fact596, fact597, fact599, fact601, fact603⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises405 : Core.studyRow (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3205136 : Nat).testBit i.val) :=
  Core.mk_realises 3205136 (dec_false fact560) (dec_false fact562) (dec_false fact564) (dec_false fact566) (dec_true fact569) (dec_false fact571) (dec_false fact573) (dec_false fact575) (dec_false fact577) (dec_false fact579) (dec_false fact581) (dec_true fact583) (dec_false fact584) (dec_true fact586) (dec_true fact588) (dec_true fact591) (dec_false fact592) (dec_false fact594) (dec_false fact596) (dec_false fact597) (dec_true fact599) (dec_true fact601) (dec_false fact603)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow405 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205136 : Nat).testBit i.val) :=
  ⟨(((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact605, realises405⟩
-- 10001000000101110000110: sum(cofinite-naturals, closed-extension(product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness406 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))))) := ⟨fact607, fact609, fact611, fact613, fact615, fact616, fact617, fact619, fact621, fact623, fact625, fact627, fact629, fact631, fact633, fact635, fact637, fact639, fact643, fact645, fact647, fact649, fact650⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises406 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (3205137 : Nat).testBit i.val) :=
  Core.mk_realises 3205137 (dec_true fact607) (dec_false fact609) (dec_false fact611) (dec_false fact613) (dec_true fact615) (dec_false fact616) (dec_false fact617) (dec_false fact619) (dec_false fact621) (dec_false fact623) (dec_false fact625) (dec_true fact627) (dec_false fact629) (dec_true fact631) (dec_true fact633) (dec_true fact635) (dec_false fact637) (dec_false fact639) (dec_false fact643) (dec_false fact645) (dec_true fact647) (dec_true fact649) (dec_false fact650)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow406 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205137 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))), inferInstance, fact652, realises406⟩
-- 11001000000101110000110: sum(cofinite-naturals, product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness407 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) := ⟨fact653, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises407 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))) = (fun i ↦ (3205139 : Nat).testBit i.val) :=
  Core.mk_realises 3205139 (dec_true fact653) (dec_true fact655) (dec_false fact656) (dec_false fact657) (dec_true fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_true fact665) (dec_false fact666) (dec_true fact667) (dec_true fact668) (dec_true fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_true fact674) (dec_true fact675) (dec_false fact676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow407 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205139 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))), inferInstance, fact677, realises407⟩
-- 10000000000111110000110: sum(cantor-set, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness412 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises412 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3209217 : Nat).testBit i.val) :=
  Core.mk_realises 3209217 (dec_true fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_true fact689) (dec_true fact690) (dec_true fact691) (dec_true fact692) (dec_true fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_true fact698) (dec_true fact699) (dec_false fact700)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow412 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209217 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact701, realises412⟩
-- 00001000000111110000110: sum(cantor-set, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness413 : (¬(TopologyByExample.TDSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises413 : Core.studyRow ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3209232 : Nat).testBit i.val) :=
  Core.mk_realises 3209232 (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_true fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_true fact713) (dec_true fact715) (dec_true fact716) (dec_true fact717) (dec_true fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_true fact723) (dec_true fact724) (dec_false fact725)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow413 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209232 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact726, realises413⟩
-- 10001000000111110000110: open-extension(sum(cantor-set, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness414 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) := ⟨fact728, fact729, fact730, fact731, fact733, fact735, fact737, fact739, fact741, fact743, fact745, fact747, fact748, fact750, fact752, fact754, fact756, fact757, fact759, fact761, fact763, fact765, fact767⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises414 : Core.studyRow (TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3209233 : Nat).testBit i.val) :=
  Core.mk_realises 3209233 (dec_true fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_true fact733) (dec_false fact735) (dec_false fact737) (dec_false fact739) (dec_false fact741) (dec_false fact743) (dec_false fact745) (dec_true fact747) (dec_true fact748) (dec_true fact750) (dec_true fact752) (dec_true fact754) (dec_false fact756) (dec_false fact757) (dec_false fact759) (dec_false fact761) (dec_true fact763) (dec_true fact765) (dec_false fact767)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow414 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact769, realises414⟩
-- 11001000000111110000110: sum(cantor-set, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness415 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact727, fact770, fact771, fact772, fact732, fact734, fact736, fact738, fact740, fact742, fact744, fact746, fact773, fact749, fact751, fact753, fact755, fact774, fact758, fact760, fact762, fact764, fact766⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises415 : Core.studyRow ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3209235 : Nat).testBit i.val) :=
  Core.mk_realises 3209235 (dec_true fact727) (dec_true fact770) (dec_false fact771) (dec_false fact772) (dec_true fact732) (dec_false fact734) (dec_false fact736) (dec_false fact738) (dec_false fact740) (dec_false fact742) (dec_false fact744) (dec_true fact746) (dec_true fact773) (dec_true fact749) (dec_true fact751) (dec_true fact753) (dec_false fact755) (dec_false fact774) (dec_false fact758) (dec_false fact760) (dec_true fact762) (dec_true fact764) (dec_false fact766)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow415 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209235 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact768, realises415⟩
-- 00000000011101100001110: sum(sum(nat-top-scott, khalimsky-line), sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness440 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact776, fact778, fact780, fact782, fact783, fact784, fact785, fact787, fact788, fact790, fact792, fact794, fact796, fact798, fact800, fact801, fact803, fact805, fact807, fact811, fact813, fact815, fact816⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises440 : Core.studyRow (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3698176 : Nat).testBit i.val) :=
  Core.mk_realises 3698176 (dec_false fact776) (dec_false fact778) (dec_false fact780) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact787) (dec_false fact788) (dec_true fact790) (dec_true fact792) (dec_true fact794) (dec_false fact796) (dec_true fact798) (dec_true fact800) (dec_false fact801) (dec_false fact803) (dec_false fact805) (dec_false fact807) (dec_true fact811) (dec_true fact813) (dec_true fact815) (dec_false fact816)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow440 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698176 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact818, realises440⟩
-- 10000001011101100001110: sum(khalimsky-line, sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness441 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises441 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3698305 : Nat).testBit i.val) :=
  Core.mk_realises 3698305 (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact830) (dec_false fact831) (dec_true fact832) (dec_true fact833) (dec_true fact834) (dec_false fact835) (dec_true fact836) (dec_true fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_true fact842) (dec_true fact843) (dec_true fact844) (dec_false fact845)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow441 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698305 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact846, realises441⟩
-- 00000000011111100001110: sum(nat-top-scott, sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness450 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact864, fact865, fact866, fact867, fact868, fact869, fact870⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises450 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3702272 : Nat).testBit i.val) :=
  Core.mk_realises 3702272 (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856) (dec_true fact857) (dec_true fact858) (dec_true fact859) (dec_true fact860) (dec_true fact861) (dec_false fact862) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_true fact867) (dec_true fact868) (dec_true fact869) (dec_false fact870)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow450 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact871, realises450⟩
-- 10000001011111100001110: sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness451 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact820, fact872, fact873, fact874, fact292, fact294, fact296, fact829, fact300, fact304, fact307, fact310, fact475, fact315, fact319, fact321, fact863, fact875, fact876, fact810, fact332, fact335, fact337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises451 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3702401 : Nat).testBit i.val) :=
  Core.mk_realises 3702401 (dec_true fact820) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact292) (dec_false fact294) (dec_false fact296) (dec_true fact829) (dec_false fact300) (dec_true fact304) (dec_true fact307) (dec_true fact310) (dec_true fact475) (dec_true fact315) (dec_true fact319) (dec_false fact321) (dec_false fact863) (dec_false fact875) (dec_false fact876) (dec_true fact810) (dec_true fact332) (dec_true fact335) (dec_false fact337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow451 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702401 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact340, realises451⟩
-- 00000000000111110001110: sum(closed-ray-bounded-rationals, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness478 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact897, fact898, fact899, fact900⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises478 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3733504 : Nat).testBit i.val) :=
  Core.mk_realises 3733504 (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact888) (dec_true fact889) (dec_true fact890) (dec_true fact891) (dec_true fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_true fact897) (dec_true fact898) (dec_true fact899) (dec_false fact900)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow478 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733504 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact901, realises478⟩
-- 10000000000111110001110: sum(cofinite-naturals, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness479 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) := ⟨fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises479 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (3733505 : Nat).testBit i.val) :=
  Core.mk_realises 3733505 (dec_true fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_true fact914) (dec_true fact915) (dec_true fact916) (dec_true fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_true fact921) (dec_true fact922) (dec_true fact923) (dec_false fact924)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow479 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733505 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact925, realises479⟩
-- 00000000011111110001110: sum(nat-top-scott, sum(nat-upper-alexandrov, closed-ray-bounded-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness484 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) := ⟨fact926, fact927, fact928, fact929, fact931, fact933, fact935, fact936, fact938, fact940, fact942, fact944, fact946, fact948, fact950, fact952, fact954, fact955, fact956, fact958, fact960, fact962, fact964⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises484 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) = (fun i ↦ (3735040 : Nat).testBit i.val) :=
  Core.mk_realises 3735040 (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact931) (dec_false fact933) (dec_false fact935) (dec_false fact936) (dec_false fact938) (dec_true fact940) (dec_true fact942) (dec_true fact944) (dec_true fact946) (dec_true fact948) (dec_true fact950) (dec_true fact952) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact958) (dec_true fact960) (dec_true fact962) (dec_false fact964)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow484 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))), inferInstance, fact966, realises484⟩
-- 10000001011111110001110: sum(nat-upper-alexandrov, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness485 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) := ⟨fact967, fact968, fact969, fact970, fact930, fact932, fact934, fact971, fact937, fact939, fact941, fact943, fact945, fact947, fact949, fact951, fact953, fact972, fact973, fact957, fact959, fact961, fact963⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises485 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (3735169 : Nat).testBit i.val) :=
  Core.mk_realises 3735169 (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact930) (dec_false fact932) (dec_false fact934) (dec_true fact971) (dec_false fact937) (dec_true fact939) (dec_true fact941) (dec_true fact943) (dec_true fact945) (dec_true fact947) (dec_true fact949) (dec_true fact951) (dec_false fact953) (dec_false fact972) (dec_false fact973) (dec_true fact957) (dec_true fact959) (dec_true fact961) (dec_false fact963)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow485 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735169 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact965, realises485⟩
-- 11001000000111110000001: sum(cantor-set, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness651 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((ℕ → Bool) ⊕ (CofiniteTopology ℝ))) := ⟨fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact998⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises651 : Core.studyRow ((ℕ → Bool) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4257811 : Nat).testBit i.val) :=
  Core.mk_realises 4257811 (dec_true fact974) (dec_true fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_true fact985) (dec_true fact986) (dec_true fact987) (dec_true fact988) (dec_true fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_true fact998)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow651 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257811 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (CofiniteTopology ℝ)), inferInstance, fact999, realises651⟩
-- 00000000000111110001001: closed-extension(sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness732 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises732 : Core.studyRow (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4782080 : Nat).testBit i.val) :=
  Core.mk_realises 4782080 (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_true fact1011) (dec_true fact1012) (dec_true fact1013) (dec_true fact1014) (dec_true fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow732 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1023, realises732⟩
-- 10000000000111110001001: closed-extension(sum(closed-ray-bounded-rationals, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness733 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises733 : Core.studyRow (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4782081 : Nat).testBit i.val) :=
  Core.mk_realises 4782081 (dec_true fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_true fact1035) (dec_true fact1036) (dec_true fact1037) (dec_true fact1038) (dec_true fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_true fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1046)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow733 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782081 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1047, realises733⟩
-- 00000000001101000000101: closed-extension(sum(real-scott, product(closed-ray-omega-one, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness765 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises765 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (5254144 : Nat).testBit i.val) :=
  Core.mk_realises 5254144 (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_true fact1058) (dec_true fact1059) (dec_false fact1060) (dec_true fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_false fact1069) (dec_true fact1070)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow765 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1071, realises765⟩
-- 00000000000111100000101: sum(nat-top-scott, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness795 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1072, fact1073, fact1074, fact1075, fact1077, fact1079, fact1081, fact1082, fact1084, fact1086, fact1088, fact1090, fact1092, fact1094, fact1096, fact1098, fact1100, fact1101, fact1102, fact1104, fact1106, fact1108, fact1110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises795 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5273600 : Nat).testBit i.val) :=
  Core.mk_realises 5273600 (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1077) (dec_false fact1079) (dec_false fact1081) (dec_false fact1082) (dec_false fact1084) (dec_false fact1086) (dec_false fact1088) (dec_true fact1090) (dec_true fact1092) (dec_true fact1094) (dec_true fact1096) (dec_false fact1098) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1104) (dec_true fact1106) (dec_false fact1108) (dec_true fact1110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow795 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1112, realises795⟩
-- 10000000000111100000101: product(closed-ray-omega-one, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness796 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1113, fact1114, fact1115, fact1116, fact1076, fact1078, fact1080, fact1117, fact1083, fact1085, fact1087, fact1089, fact1091, fact1093, fact1095, fact1097, fact1099, fact1118, fact1119, fact1103, fact1105, fact1107, fact1109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises796 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273601 : Nat).testBit i.val) :=
  Core.mk_realises 5273601 (dec_true fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1076) (dec_false fact1078) (dec_false fact1080) (dec_false fact1117) (dec_false fact1083) (dec_false fact1085) (dec_false fact1087) (dec_true fact1089) (dec_true fact1091) (dec_true fact1093) (dec_true fact1095) (dec_false fact1097) (dec_false fact1099) (dec_false fact1118) (dec_false fact1119) (dec_false fact1103) (dec_true fact1105) (dec_false fact1107) (dec_true fact1109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow796 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273601 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1111, realises796⟩
-- 00000000011111100000101: sum(nat-top-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness804 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1130, fact1131, fact1132, fact1134, fact1135, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises804 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5275136 : Nat).testBit i.val) :=
  Core.mk_realises 5275136 (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_true fact1130) (dec_true fact1131) (dec_true fact1132) (dec_true fact1134) (dec_true fact1135) (dec_true fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_true fact1143) (dec_false fact1144) (dec_true fact1146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow804 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1147, realises804⟩
-- 10000001011111100000101: product(closed-ray-omega-one, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness805 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1148, fact105, fact107, fact109, fact111, fact113, fact115, fact1149, fact118, fact1129, fact121, fact123, fact1133, fact126, fact1136, fact129, fact131, fact133, fact135, fact137, fact139, fact141, fact1145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises805 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275265 : Nat).testBit i.val) :=
  Core.mk_realises 5275265 (dec_true fact1148) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_true fact1149) (dec_false fact118) (dec_true fact1129) (dec_true fact121) (dec_true fact123) (dec_true fact1133) (dec_true fact126) (dec_true fact1136) (dec_false fact129) (dec_false fact131) (dec_false fact133) (dec_false fact135) (dec_false fact137) (dec_true fact139) (dec_false fact141) (dec_true fact1145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow805 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275265 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact144, realises805⟩
-- 00000000011111111000101: product(closed-ray-omega-one, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness880 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1166, fact1165, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises880 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5373440 : Nat).testBit i.val) :=
  Core.mk_realises 5373440 (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_true fact1159) (dec_true fact1160) (dec_true fact1161) (dec_true fact1162) (dec_true fact1163) (dec_true fact1164) (dec_true fact1166) (dec_true fact1165) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_true fact1170) (dec_false fact1171) (dec_true fact1172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow880 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373440 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1173, realises880⟩
-- 10000001011111111000101: closed-ray-omega-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness881 : (TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoherentSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := ⟨Shared00.fact45, Shared00.fact46, Shared00.fact43, Shared00.fact47, Shared00.fact37, Shared00.fact42, Shared00.fact44, Shared00.fact19, Shared00.fact39, Shared00.fact20, Shared00.fact22, Shared00.fact35, Shared00.fact25, Shared00.fact34, Shared00.fact26, Shared00.fact24, Shared00.fact23, Shared00.fact48, Shared00.fact40, Shared00.fact36, Shared00.fact41, Shared00.fact31, Shared00.fact21⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises881 : Core.studyRow (Topology.WithUpperSet TopologyByExample.OmegaOne) = (fun i ↦ (5373569 : Nat).testBit i.val) :=
  Core.mk_realises 5373569 (dec_true Shared00.fact45) (dec_false Shared00.fact46) (dec_false Shared00.fact43) (dec_false Shared00.fact47) (dec_false Shared00.fact37) (dec_false Shared00.fact42) (dec_false Shared00.fact44) (dec_true Shared00.fact19) (dec_false Shared00.fact39) (dec_true Shared00.fact20) (dec_true Shared00.fact22) (dec_true Shared00.fact35) (dec_true Shared00.fact25) (dec_true Shared00.fact34) (dec_true Shared00.fact26) (dec_true Shared00.fact24) (dec_true Shared00.fact23) (dec_false Shared00.fact48) (dec_false Shared00.fact40) (dec_false Shared00.fact36) (dec_true Shared00.fact41) (dec_false Shared00.fact31) (dec_true Shared00.fact21)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow881 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373569 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpperSet TopologyByExample.OmegaOne), inferInstance, Shared00.fact38, realises881⟩
-- 00000000001101000000111: closed-extension(sum(real-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness912 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises912 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7351296 : Nat).testBit i.val) :=
  Core.mk_realises 7351296 (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_true fact1184) (dec_true fact1185) (dec_false fact1186) (dec_true fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_true fact1194) (dec_true fact1195) (dec_true fact1196)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow912 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1197, realises912⟩
-- 00000000001111000000111: sum(unit-interval-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness924 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises924 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7355392 : Nat).testBit i.val) :=
  Core.mk_realises 7355392 (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_true fact1209) (dec_true fact1210) (dec_true fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_true fact1218) (dec_true fact1219) (dec_true fact1221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow924 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1222, realises924⟩
-- 00000000011101100000111: sum(khalimsky-line, sum(power-nat-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness936 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1224, fact1225, fact1226, fact1227, fact1229, fact1231, fact1233, fact1235, fact1237, fact1239, fact1241, fact1243, fact1244, fact1246, fact1248, fact1250, fact1251, fact1252, fact1253, fact1255, fact1257, fact1259, fact1261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises936 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7368192 : Nat).testBit i.val) :=
  Core.mk_realises 7368192 (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1229) (dec_false fact1231) (dec_false fact1233) (dec_false fact1235) (dec_false fact1237) (dec_true fact1239) (dec_true fact1241) (dec_true fact1243) (dec_false fact1244) (dec_true fact1246) (dec_true fact1248) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1255) (dec_true fact1257) (dec_true fact1259) (dec_true fact1261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow936 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7368192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1263, realises936⟩
-- 00001000000111100000111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness941 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises941 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7370768 : Nat).testBit i.val) :=
  Core.mk_realises 7370768 (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_true fact1275) (dec_true fact1276) (dec_true fact1277) (dec_true fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_true fact1284) (dec_true fact1285) (dec_true fact1286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow941 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370768 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1287, realises941⟩
-- 10001000000111100000111: closed-extension(product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness942 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises942 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7370769 : Nat).testBit i.val) :=
  Core.mk_realises 7370769 (dec_true fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_true fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_true fact1299) (dec_true fact1300) (dec_true fact1301) (dec_true fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_true fact1308) (dec_true fact1309) (dec_true fact1310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow942 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370769 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1311, realises942⟩
-- 00001110000111100000111: product(cantor-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness943 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1312, fact1313, fact1314, fact1315, fact1316, fact1318, fact1317, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises943 : Core.studyRow ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7370864 : Nat).testBit i.val) :=
  Core.mk_realises 7370864 (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_true fact1316) (dec_true fact1318) (dec_true fact1317) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_true fact1323) (dec_true fact1324) (dec_true fact1325) (dec_true fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_true fact1333) (dec_true fact1334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow943 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1335, realises943⟩
-- 10001110000111100000111: open-extension(cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness944 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises944 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7370865 : Nat).testBit i.val) :=
  Core.mk_realises 7370865 (dec_true fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_true fact1341) (dec_true fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_true fact1347) (dec_true fact1348) (dec_true fact1349) (dec_true fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_true fact1356) (dec_true fact1357) (dec_true fact1358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow944 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370865 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1359, realises944⟩
-- 11001110000111100000111: cantor-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness945 : (TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (T1Space TopologyByExample.CantorTwoOriginsSpace) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(T2Space TopologyByExample.CantorTwoOriginsSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (CompactSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (PrespectralSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(Finite TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(Countable TopologyByExample.CantorTwoOriginsSpace)) ∧ (FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace) ∧ (SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace) ∧ (BaireSpace TopologyByExample.CantorTwoOriginsSpace) := ⟨Shared03.fact35, Shared03.fact13, Shared03.fact32, Shared03.fact37, Shared03.fact28, Shared03.fact22, Shared03.fact21, Shared03.fact16, Shared03.fact34, Shared03.fact18, Shared03.fact17, Shared03.fact26, Shared03.fact25, Shared03.fact20, Shared03.fact19, Shared03.fact24, Shared03.fact33, Shared03.fact14, Shared03.fact29, Shared03.fact27, Shared03.fact31, Shared03.fact30, Shared03.fact23⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises945 : Core.studyRow (TopologyByExample.CantorTwoOriginsSpace) = (fun i ↦ (7370867 : Nat).testBit i.val) :=
  Core.mk_realises 7370867 (dec_true Shared03.fact35) (dec_true Shared03.fact13) (dec_false Shared03.fact32) (dec_false Shared03.fact37) (dec_true Shared03.fact28) (dec_true Shared03.fact22) (dec_true Shared03.fact21) (dec_false Shared03.fact16) (dec_false Shared03.fact34) (dec_false Shared03.fact18) (dec_false Shared03.fact17) (dec_true Shared03.fact26) (dec_true Shared03.fact25) (dec_true Shared03.fact20) (dec_true Shared03.fact19) (dec_false Shared03.fact24) (dec_false Shared03.fact33) (dec_false Shared03.fact14) (dec_false Shared03.fact29) (dec_false Shared03.fact27) (dec_true Shared03.fact31) (dec_true Shared03.fact30) (dec_true Shared03.fact23)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow945 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370867 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorTwoOriginsSpace), inferInstance, Shared03.fact36, realises945⟩
-- 00000000011111100000111: sum(power-nat-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness948 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1223, fact1360, fact1361, fact1362, fact1228, fact1230, fact1232, fact1234, fact1236, fact1238, fact1240, fact1242, fact1363, fact1245, fact1247, fact1249, fact1364, fact1365, fact1366, fact1254, fact1256, fact1258, fact1260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises948 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7372288 : Nat).testBit i.val) :=
  Core.mk_realises 7372288 (dec_false fact1223) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1228) (dec_false fact1230) (dec_false fact1232) (dec_false fact1234) (dec_false fact1236) (dec_true fact1238) (dec_true fact1240) (dec_true fact1242) (dec_true fact1363) (dec_true fact1245) (dec_true fact1247) (dec_false fact1249) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1254) (dec_true fact1256) (dec_true fact1258) (dec_true fact1260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow948 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1262, realises948⟩
-- 00000000000101110000111: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness990 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) := ⟨fact1367, fact1368, fact1369, fact1370, fact1372, fact1374, fact1376, fact1377, fact1379, fact1381, fact1383, fact1385, fact1387, fact1389, fact1391, fact1393, fact1395, fact1396, fact1397, fact1399, fact1401, fact1403, fact1407⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises990 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (7399424 : Nat).testBit i.val) :=
  Core.mk_realises 7399424 (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1372) (dec_false fact1374) (dec_false fact1376) (dec_false fact1377) (dec_false fact1379) (dec_false fact1381) (dec_false fact1383) (dec_true fact1385) (dec_false fact1387) (dec_true fact1389) (dec_true fact1391) (dec_true fact1393) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1399) (dec_true fact1401) (dec_true fact1403) (dec_true fact1407)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow990 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))), inferInstance, fact1409, realises990⟩
-- 10000000000101110000111: sum(nat-two-tops-alexandrov, product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness991 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool)))) := ⟨fact1410, fact1411, fact1412, fact1413, fact1371, fact1373, fact1375, fact1414, fact1378, fact1380, fact1382, fact1384, fact1386, fact1388, fact1390, fact1392, fact1394, fact1415, fact1416, fact1398, fact1400, fact1402, fact1406⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises991 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))) = (fun i ↦ (7399425 : Nat).testBit i.val) :=
  Core.mk_realises 7399425 (dec_true fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1371) (dec_false fact1373) (dec_false fact1375) (dec_false fact1414) (dec_false fact1378) (dec_false fact1380) (dec_false fact1382) (dec_true fact1384) (dec_false fact1386) (dec_true fact1388) (dec_true fact1390) (dec_true fact1392) (dec_false fact1394) (dec_false fact1415) (dec_false fact1416) (dec_false fact1398) (dec_true fact1400) (dec_true fact1402) (dec_true fact1406)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow991 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((ℕ) × (ℕ → Bool))), inferInstance, fact1408, realises991⟩
-- 00001000000101110000111: closed-extension(sum(product(discrete-naturals, cantor-set), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness992 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises992 : Core.studyRow (TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7399440 : Nat).testBit i.val) :=
  Core.mk_realises 7399440 (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_true fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_true fact1428) (dec_false fact1429) (dec_true fact1430) (dec_true fact1431) (dec_true fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow992 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1440, realises992⟩
-- 10001000000101110000111: closed-extension(sum(cofinite-naturals, product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness993 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool))))) := ⟨fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises993 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (7399441 : Nat).testBit i.val) :=
  Core.mk_realises 7399441 (dec_true fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452) (dec_false fact1453) (dec_true fact1454) (dec_true fact1455) (dec_true fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow993 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399441 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) × (ℕ → Bool)))), inferInstance, fact1464, realises993⟩
-- 00001110000101110000111: sum(nat-top-scott, product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness994 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool)))) := ⟨fact1465, fact1466, fact1467, fact1468, fact1469, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises994 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))) = (fun i ↦ (7399536 : Nat).testBit i.val) :=
  Core.mk_realises 7399536 (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_true fact1473) (dec_true fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_true fact1479) (dec_false fact1480) (dec_true fact1481) (dec_true fact1482) (dec_true fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_true fact1488) (dec_true fact1489) (dec_true fact1490)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow994 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399536 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((ℕ) × (ℕ → Bool))), inferInstance, fact1491, realises994⟩
-- 10001110000101110000111: closed-extension(product(discrete-naturals, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness995 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool)))) := ⟨fact606, fact608, fact610, fact612, fact614, fact1492, fact1493, fact618, fact620, fact622, fact624, fact626, fact628, fact630, fact632, fact634, fact636, fact638, fact642, fact644, fact646, fact648, fact1494⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises995 : Core.studyRow (TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))) = (fun i ↦ (7399537 : Nat).testBit i.val) :=
  Core.mk_realises 7399537 (dec_true fact606) (dec_false fact608) (dec_false fact610) (dec_false fact612) (dec_true fact614) (dec_true fact1492) (dec_true fact1493) (dec_false fact618) (dec_false fact620) (dec_false fact622) (dec_false fact624) (dec_true fact626) (dec_false fact628) (dec_true fact630) (dec_true fact632) (dec_true fact634) (dec_false fact636) (dec_false fact638) (dec_false fact642) (dec_false fact644) (dec_true fact646) (dec_true fact648) (dec_true fact1494)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow995 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399537 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℕ) × (ℕ → Bool))), inferInstance, fact651, realises995⟩
-- 10000000000111110000111: sum(cantor-set, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1002 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1002 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7403521 : Nat).testBit i.val) :=
  Core.mk_realises 7403521 (dec_true fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_true fact1507) (dec_true fact1508) (dec_true fact1509) (dec_true fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_true fact1515) (dec_true fact1516) (dec_true fact1517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1002 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403521 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1518, realises1002⟩
-- 00001000000111110000111: closed-extension(sum(cantor-set, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1003 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1003 : Core.studyRow (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7403536 : Nat).testBit i.val) :=
  Core.mk_realises 7403536 (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_true fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_true fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1533) (dec_true fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1003 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403536 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1542, realises1003⟩
-- 10001000000111110000111: closed-extension(sum(cantor-set, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1004 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1004 : Core.studyRow (TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7403537 : Nat).testBit i.val) :=
  Core.mk_realises 7403537 (dec_true fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_true fact1554) (dec_true fact1555) (dec_true fact1556) (dec_true fact1557) (dec_true fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1004 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403537 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℕ → Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1566, realises1004⟩
-- 00001110000111110000111: sum(cantor-set, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1005 : (¬(TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1005 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7403632 : Nat).testBit i.val) :=
  Core.mk_realises 7403632 (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_true fact1572) (dec_true fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_true fact1578) (dec_true fact1579) (dec_true fact1580) (dec_true fact1581) (dec_true fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1005 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403632 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1590, realises1005⟩
-- 11111110000101110100111: product(discrete-naturals, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1013 : (TopologyByExample.TDSpace ((ℕ) × (ℕ → Bool))) ∧ (T1Space ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.KCSpace ((ℕ) × (ℕ → Bool))) ∧ (T2Space ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.DSpace ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.SoberSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(AlexandrovDiscrete ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) × (ℕ → Bool)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(CompactSpace ((ℕ) × (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℕ) × (ℕ → Bool))) ∧ (PrespectralSpace ((ℕ) × (ℕ → Bool))) ∧ (TopologyByExample.CoherentSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) × (ℕ → Bool)))) ∧ (ZeroDimensionalSpace ((ℕ) × (ℕ → Bool))) ∧ (¬(Finite ((ℕ) × (ℕ → Bool)))) ∧ (¬(Countable ((ℕ) × (ℕ → Bool)))) ∧ (FirstCountableTopology ((ℕ) × (ℕ → Bool))) ∧ (SecondCountableTopology ((ℕ) × (ℕ → Bool))) ∧ (BaireSpace ((ℕ) × (ℕ → Bool))) := ⟨fact550, fact654, fact526, fact525, fact567, fact1472, fact1471, fact555, fact502, fact507, fact510, fact513, fact516, fact519, fact522, fact527, fact530, fact1591, fact641, fact535, fact539, fact542, fact1405⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1013 : Core.studyRow ((ℕ) × (ℕ → Bool)) = (fun i ↦ (7530623 : Nat).testBit i.val) :=
  Core.mk_realises 7530623 (dec_true fact550) (dec_true fact654) (dec_true fact526) (dec_true fact525) (dec_true fact567) (dec_true fact1472) (dec_true fact1471) (dec_false fact555) (dec_false fact502) (dec_false fact507) (dec_false fact510) (dec_true fact513) (dec_false fact516) (dec_true fact519) (dec_true fact522) (dec_true fact527) (dec_false fact530) (dec_true fact1591) (dec_false fact641) (dec_false fact535) (dec_true fact539) (dec_true fact542) (dec_true fact1405)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1013 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7530623 : Nat).testBit i.val) :=
  ⟨((ℕ) × (ℕ → Bool)), inferInstance, fact547, realises1013⟩
-- 00000000011101100001111: sum(nat-top-scott, sum(khalimsky-line, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1037 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1592, fact1593, fact1594, fact1595, fact1597, fact1599, fact1601, fact1602, fact1604, fact1606, fact1608, fact1610, fact1612, fact1614, fact1616, fact1618, fact1620, fact1621, fact1622, fact1624, fact1626, fact1628, fact1630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1037 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7892480 : Nat).testBit i.val) :=
  Core.mk_realises 7892480 (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1597) (dec_false fact1599) (dec_false fact1601) (dec_false fact1602) (dec_false fact1604) (dec_true fact1606) (dec_true fact1608) (dec_true fact1610) (dec_false fact1612) (dec_true fact1614) (dec_true fact1616) (dec_false fact1618) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_true fact1624) (dec_true fact1626) (dec_true fact1628) (dec_true fact1630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1037 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1632, realises1037⟩
-- 10000001011101100001111: sum(khalimsky-line, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1038 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1633, fact1634, fact1635, fact1636, fact1596, fact1598, fact1600, fact1637, fact1603, fact1605, fact1607, fact1609, fact1611, fact1613, fact1615, fact1617, fact1619, fact1638, fact1639, fact1623, fact1625, fact1627, fact1629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1038 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892609 : Nat).testBit i.val) :=
  Core.mk_realises 7892609 (dec_true fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1596) (dec_false fact1598) (dec_false fact1600) (dec_true fact1637) (dec_false fact1603) (dec_true fact1605) (dec_true fact1607) (dec_true fact1609) (dec_false fact1611) (dec_true fact1613) (dec_true fact1615) (dec_false fact1617) (dec_false fact1619) (dec_false fact1638) (dec_false fact1639) (dec_true fact1623) (dec_true fact1625) (dec_true fact1627) (dec_true fact1629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1038 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1631, realises1038⟩
-- 00000000011111100001111: sum(nat-top-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1052 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1052 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7896576 : Nat).testBit i.val) :=
  Core.mk_realises 7896576 (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_true fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652) (dec_true fact1653) (dec_true fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_true fact1659) (dec_true fact1660) (dec_true fact1661) (dec_true fact1662)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1052 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1663, realises1052⟩
-- 10000001011111100001111: product(closed-ray-bounded-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1053 : (TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact819, fact219, fact221, fact223, fact225, fact227, fact229, fact828, fact232, fact303, fact236, fact238, fact474, fact241, fact318, fact244, fact246, fact248, fact250, fact809, fact253, fact255, fact1220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1053 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7896705 : Nat).testBit i.val) :=
  Core.mk_realises 7896705 (dec_true fact819) (dec_false fact219) (dec_false fact221) (dec_false fact223) (dec_false fact225) (dec_false fact227) (dec_false fact229) (dec_true fact828) (dec_false fact232) (dec_true fact303) (dec_true fact236) (dec_true fact238) (dec_true fact474) (dec_true fact241) (dec_true fact318) (dec_false fact244) (dec_false fact246) (dec_false fact248) (dec_false fact250) (dec_true fact809) (dec_true fact253) (dec_true fact255) (dec_true fact1220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1053 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896705 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact258, realises1053⟩
-- 10000000000111110001111: closed-extension(sum(cofinite-naturals, closed-ray-bounded-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1086 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) := ⟨fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1086 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) = (fun i ↦ (7927809 : Nat).testBit i.val) :=
  Core.mk_realises 7927809 (dec_true fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677) (dec_true fact1678) (dec_true fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_true fact1683) (dec_true fact1684) (dec_true fact1685) (dec_true fact1686)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1086 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927809 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))), inferInstance, fact1687, realises1086⟩
-- 00000000011111110001111: sum(nat-top-scott, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1093 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1093 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7929344 : Nat).testBit i.val) :=
  Core.mk_realises 7929344 (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_true fact1697) (dec_true fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702) (dec_true fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_true fact1707) (dec_true fact1708) (dec_true fact1709) (dec_true fact1710)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1093 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1711, realises1093⟩
-- 10000001011111110001111: closed-ray-bounded-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1094 : (TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := ⟨Shared01.fact76, Shared01.fact77, Shared01.fact72, Shared01.fact78, Shared01.fact67, Shared01.fact71, Shared01.fact75, Shared01.fact56, Shared01.fact74, Shared01.fact57, fact235, Shared01.fact63, Shared01.fact60, Shared01.fact62, Shared01.fact61, Shared01.fact59, Shared01.fact73, Shared01.fact80, Shared01.fact69, Shared01.fact66, Shared01.fact70, Shared01.fact65, Shared01.fact58⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1094 : Core.studyRow (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) = (fun i ↦ (7929473 : Nat).testBit i.val) :=
  Core.mk_realises 7929473 (dec_true Shared01.fact76) (dec_false Shared01.fact77) (dec_false Shared01.fact72) (dec_false Shared01.fact78) (dec_false Shared01.fact67) (dec_false Shared01.fact71) (dec_false Shared01.fact75) (dec_true Shared01.fact56) (dec_false Shared01.fact74) (dec_true Shared01.fact57) (dec_true fact235) (dec_true Shared01.fact63) (dec_true Shared01.fact60) (dec_true Shared01.fact62) (dec_true Shared01.fact61) (dec_true Shared01.fact59) (dec_false Shared01.fact73) (dec_false Shared01.fact80) (dec_false Shared01.fact69) (dec_true Shared01.fact66) (dec_true Shared01.fact70) (dec_true Shared01.fact65) (dec_true Shared01.fact58)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1094 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929473 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)), inferInstance, Shared01.fact64, realises1094⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
