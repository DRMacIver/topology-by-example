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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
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
Generated witness proof shard 02 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp1 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp3 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp4 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp5 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp6 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp8 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp9 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp10 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp12 := (TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp15 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp16 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp17 := (TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp20 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp22 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))
private noncomputable abbrev sp24 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp27 := (ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp30 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp31 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)
private noncomputable abbrev sp32 := (TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp33 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp34 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp35 := (WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))
private noncomputable abbrev sp37 := TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp38 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp39 := TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp40 := (CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp41 := (CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp42 := (CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp43 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp44 := (CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp45 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp46 := (TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp47 := (TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp48 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp49 := (CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp50 := (CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp51 := (CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension (CofiniteTopology ℕ)
private noncomputable abbrev sp53 := (ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp54 := (TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp55 := (ℕ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp56 := TopologyByExample.OpenExtension (OnePoint (ℕ))
private noncomputable abbrev sp57 := (CofiniteTopology ℕ) × (CofiniteTopology ℝ)
private noncomputable abbrev sp58 := (ℕ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp59 := TopologyByExample.CocountableTopology ℝ
private noncomputable abbrev sp60 := (CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp61 := (CofiniteTopology ℕ) ⊕ (ℕ)
private theorem fact0 : TopologyByExample.TDSpace (sp29) :=
  propLogic67 _ _ _ Shared02.fact733 Shared02.fact610 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact1 : ¬(T1Space (sp29)) :=
  propLogic68 _ _ _ Shared02.fact614 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic68 _ _ _ Shared02.fact603 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact3 : ¬(T2Space (sp29)) :=
  propLogic68 _ _ _ Shared02.fact616 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic68 _ _ _ Shared02.fact597 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic68 _ _ _ Shared02.fact617 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic68 _ _ _ Shared02.fact609 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic68 _ _ _ Shared02.fact572 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic68 _ _ _ Shared02.fact607 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic68 _ _ _ Shared02.fact579 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic68 _ _ _ Shared02.fact581 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact11 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic67 _ _ _ Shared01.fact782 Shared02.fact591 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact12 : CompactSpace (sp29) :=
  propLogic67 _ _ _ Shared01.fact778 Shared02.fact586 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact13 : LocallyCompactSpace (sp29) :=
  propLogic67 _ _ _ Shared01.fact781 Shared02.fact604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact14 : ¬(PrespectralSpace (sp29)) :=
  propLogic69 _ _ _ Shared02.fact734 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic69 _ _ _ Shared02.fact710 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic69 _ _ _ Shared00.fact977 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic68 _ _ _ Shared02.fact620 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact18 : ¬(Finite (sp29)) :=
  propLogic68 _ _ _ Shared02.fact600 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact19 : ¬(Countable (sp29)) :=
  propLogic68 _ _ _ Shared02.fact595 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact20 : ¬(FirstCountableTopology (sp29)) :=
  propLogic68 _ _ _ Shared02.fact601 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact21 : ¬(SecondCountableTopology (sp29)) :=
  propLogic68 _ _ _ Shared02.fact608 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact22 : ¬(BaireSpace (sp29)) :=
  propLogic68 _ _ _ Shared02.fact580 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact23 : T0Space (sp29) :=
  propLogic67 _ _ _ Shared02.fact745 Shared02.fact612 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact24 : TopologyByExample.TDSpace (sp9) :=
  propLogic67 _ _ _ Shared03.fact129 Shared02.fact610 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact25 : ¬(T1Space (sp9)) :=
  propLogic69 _ _ _ Shared03.fact131 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic69 _ _ _ Shared03.fact111 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact27 : ¬(T2Space (sp9)) :=
  propLogic69 _ _ _ Shared03.fact133 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact28 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic68 _ _ _ Shared02.fact597 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic68 _ _ _ Shared02.fact617 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic68 _ _ _ Shared02.fact609 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact31 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic68 _ _ _ Shared02.fact572 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic68 _ _ _ Shared02.fact607 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic68 _ _ _ Shared02.fact579 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic68 _ _ _ Shared02.fact581 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact35 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic67 _ _ _ Shared03.fact96 Shared02.fact591 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact36 : CompactSpace (sp9) :=
  propLogic67 _ _ _ Shared03.fact87 Shared02.fact586 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact37 : LocallyCompactSpace (sp9) :=
  propLogic67 _ _ _ Shared03.fact112 Shared02.fact604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact38 : PrespectralSpace (sp9) :=
  propLogic67 _ _ _ Shared03.fact91 Shared02.fact588 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact39 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic67 _ _ _ Shared03.fact84 Shared02.fact584 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic69 _ _ _ Shared03.fact100 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic69 _ _ _ Shared03.fact144 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact42 : ¬(Finite (sp9)) :=
  propLogic69 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact43 : ¬(Countable (sp9)) :=
  propLogic69 _ _ _ Shared03.fact98 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact44 : ¬(FirstCountableTopology (sp9)) :=
  propLogic68 _ _ _ Shared02.fact601 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact45 : ¬(SecondCountableTopology (sp9)) :=
  propLogic69 _ _ _ Shared03.fact118 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact46 : ¬(BaireSpace (sp9)) :=
  propLogic68 _ _ _ Shared02.fact580 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact47 : T0Space (sp9) :=
  propLogic67 _ _ _ Shared03.fact130 Shared02.fact612 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact48 : TopologyByExample.TDSpace (sp57) :=
  propLogic14 _ _ _ Shared03.fact651 Shared03.fact62 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact49 : TopologyByExample.TDSpace (sp36) :=
  propLogic12 _ _ fact48 («conditional_rule.open-extension-t-d» (X := (sp57)))
private theorem fact50 : ¬(T1Space (sp36)) :=
  have h104 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h104
  have h103 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h104
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h103
  have h106 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h107 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h106
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h107
  have h108 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h106
    let h_uncountable := h107
    exact (inferInstance))
  let : Infinite ℝ := h108
  have h105 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h106
    let h_uncountable := h107
    let h_infinite := h108
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h105
  have _h102 : Nonempty (sp57) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact51 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have h113 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h113
  have h112 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h113
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h112
  have h115 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h116 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h115
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h116
  have h117 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h115
    let h_uncountable := h116
    exact (inferInstance))
  let : Infinite ℝ := h117
  have h114 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h115
    let h_uncountable := h116
    let h_infinite := h117
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h114
  have _h111 : Nonempty (sp57) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact52 : ¬(T2Space (sp36)) :=
  have h122 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h122
  have h121 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h122
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h121
  have h124 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h125 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h124
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h125
  have h126 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h124
    let h_uncountable := h125
    exact (inferInstance))
  let : Infinite ℝ := h126
  have h123 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h124
    let h_uncountable := h125
    let h_infinite := h126
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h123
  have _h120 : Nonempty (sp57) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact53 : TopologyByExample.DSpace (sp57) :=
  propLogic14 _ _ _ Shared03.fact617 Shared03.fact44 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact54 : TopologyByExample.DSpace (sp36) :=
  propLogic12 _ _ fact53 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact55 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  have h135 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h135
  have _h134 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h135
    exact (inferInstance))
  have h137 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h138 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h137
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h138
  have h139 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h137
    let h_uncountable := h138
    exact (inferInstance))
  let : Infinite ℝ := h139
  have _h136 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h137
    let h_uncountable := h138
    let h_infinite := h139
    exact (inferInstance))
  propLogic45 _ _ _ _ _ Shared03.fact618 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact56 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic37 _ _ fact55 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact57 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  have h145 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h145
  have _h144 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h145
    exact (inferInstance))
  have h147 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h148 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h147
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h148
  have h149 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h147
    let h_uncountable := h148
    exact (inferInstance))
  let : Infinite ℝ := h149
  have _h146 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h147
    let h_uncountable := h148
    let h_infinite := h149
    exact (inferInstance))
  propLogic43 _ _ _ Shared03.fact619 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact58 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic37 _ _ fact57 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact59 : ¬(AlexandrovDiscrete (sp57)) :=
  have h155 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h155
  have _h154 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h155
    exact (inferInstance))
  have h157 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h158 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h157
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h158
  have h159 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h157
    let h_uncountable := h158
    exact (inferInstance))
  let : Infinite ℝ := h159
  have _h156 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h157
    let h_uncountable := h158
    let h_infinite := h159
    exact (inferInstance))
  propLogic43 _ _ _ Shared03.fact614 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact60 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic37 _ _ fact59 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact61 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have h165 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h165
  have _h164 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h165
    exact (inferInstance))
  have h167 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h168 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h167
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h168
  have h169 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h167
    let h_uncountable := h168
    exact (inferInstance))
  let : Infinite ℝ := h169
  have _h166 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h167
    let h_uncountable := h168
    let h_infinite := h169
    exact (inferInstance))
  propLogic45 _ _ _ _ _ Shared03.fact652 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact62 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic37 _ _ fact61 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact63 : ¬(TopologyByExample.BSpace (sp57)) :=
  have h175 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h175
  have _h174 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h175
    exact (inferInstance))
  have h177 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h178 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h177
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h178
  have h179 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h177
    let h_uncountable := h178
    exact (inferInstance))
  let : Infinite ℝ := h179
  have _h176 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h177
    let h_uncountable := h178
    let h_infinite := h179
    exact (inferInstance))
  propLogic43 _ _ _ Shared03.fact621 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact64 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic37 _ _ fact63 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact65 : ¬(TopologyByExample.CSpace (sp57)) :=
  have h185 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h185
  have _h184 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h185
    exact (inferInstance))
  have h187 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h188 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h187
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h188
  have h189 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h187
    let h_uncountable := h188
    exact (inferInstance))
  let : Infinite ℝ := h189
  have _h186 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h187
    let h_uncountable := h188
    let h_infinite := h189
    exact (inferInstance))
  propLogic43 _ _ _ Shared03.fact620 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact66 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic37 _ _ fact65 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact67 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic14 _ _ _ Shared03.fact636 Shared03.fact55 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact68 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic12 _ _ fact67 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact69 : CompactSpace (sp36) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact70 : LocallyCompactSpace (sp57) :=
  propLogic14 _ _ _ Shared03.fact635 Shared03.fact54 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact71 : LocallyCompactSpace (sp36) :=
  propLogic12 _ _ fact70 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact72 : PrespectralSpace (sp57) :=
  propLogic14 _ _ _ Shared03.fact633 Shared03.fact53 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact73 : PrespectralSpace (sp36) :=
  propLogic12 _ _ fact72 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact74 : TopologicalSpace.NoetherianSpace (sp57) :=
  propLogic14 _ _ _ Shared03.fact632 Shared03.fact50 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact75 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp57)))
private theorem fact76 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic12 _ _ fact75 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact77 : TopologicalSpace.NoetherianSpace (sp36) :=
  propLogic12 _ _ fact74 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact78 : ¬(ZeroDimensionalSpace (sp36)) :=
  have h217 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h217
  have h216 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h217
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h216
  have h219 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h220 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h219
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h220
  have h221 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h219
    let h_uncountable := h220
    exact (inferInstance))
  let : Infinite ℝ := h221
  have h218 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h219
    let h_uncountable := h220
    let h_infinite := h221
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h218
  have _h215 : Nonempty (sp57) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact79 : ¬(Finite (sp57)) :=
  have h226 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h226
  have _h225 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h226
    exact (inferInstance))
  have h228 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h229 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h228
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h229
  have h230 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h228
    let h_uncountable := h229
    exact (inferInstance))
  let : Infinite ℝ := h230
  have _h227 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h228
    let h_uncountable := h229
    let h_infinite := h230
    exact (inferInstance))
  propLogic43 _ _ _ Shared03.fact642 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact80 : ¬(Finite (sp36)) :=
  propLogic37 _ _ fact79 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact81 : ¬(Countable (sp57)) :=
  have h236 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h236
  have _h235 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h236
    exact (inferInstance))
  have h238 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h239 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h238
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h239
  have h240 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h238
    let h_uncountable := h239
    exact (inferInstance))
  let : Infinite ℝ := h240
  have _h237 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h238
    let h_uncountable := h239
    let h_infinite := h240
    exact (inferInstance))
  propLogic46 _ _ _ Shared03.fact58 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact82 : ¬(Countable (sp36)) :=
  propLogic37 _ _ fact81 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact83 : ¬(FirstCountableTopology (sp57)) :=
  have h246 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h246
  have _h245 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h246
    exact (inferInstance))
  propLogic33 _ _ Shared03.fact41 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact84 : ¬(FirstCountableTopology (sp36)) :=
  propLogic37 _ _ fact83 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact85 : ¬(SecondCountableTopology (sp57)) :=
  have h252 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h252
  have _h251 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h252
    exact (inferInstance))
  propLogic33 _ _ Shared03.fact59 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact86 : ¬(SecondCountableTopology (sp36)) :=
  propLogic37 _ _ fact85 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact87 : ¬(BaireSpace (sp57)) :=
  have h258 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h258
  have _h257 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h258
    exact (inferInstance))
  have h260 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h261 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h260
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h261
  have h262 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h260
    let h_uncountable := h261
    exact (inferInstance))
  let : Infinite ℝ := h262
  have _h259 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h260
    let h_uncountable := h261
    let h_infinite := h262
    exact (inferInstance))
  propLogic40 _ _ _ _ _ _ _ Shared03.fact626 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact88 : ¬(BaireSpace (sp36)) :=
  propLogic37 _ _ fact87 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact89 : T0Space (sp57) :=
  propLogic14 _ _ _ Shared03.fact657 Shared03.fact64 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact90 : T0Space (sp36) :=
  propLogic12 _ _ fact89 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact91 : T1Space (sp57) :=
  propLogic14 _ _ _ Shared03.fact616 Shared03.fact43 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact92 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have h273 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h273
  have _h272 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h273
    exact (inferInstance))
  have h275 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h276 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h275
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h276
  have h277 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h275
    let h_uncountable := h276
    exact (inferInstance))
  let : Infinite ℝ := h277
  have _h274 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h275
    let h_uncountable := h276
    let h_infinite := h277
    exact (inferInstance))
  propLogic42 _ _ _ Shared03.fact647 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact93 : ¬(T2Space (sp57)) :=
  have h281 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h281
  have _h280 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h281
    exact (inferInstance))
  have h283 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h284 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h283
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h284
  have h285 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h283
    let h_uncountable := h284
    exact (inferInstance))
  let : Infinite ℝ := h285
  have _h282 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h283
    let h_uncountable := h284
    let h_infinite := h285
    exact (inferInstance))
  propLogic43 _ _ _ Shared03.fact661 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact94 : CompactSpace (sp57) :=
  propLogic14 _ _ _ Shared03.fact630 Shared03.fact52 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact95 : ¬(ZeroDimensionalSpace (sp57)) :=
  have h291 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h291
  have _h290 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h291
    exact (inferInstance))
  have h293 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h294 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h293
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h294
  have h295 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h293
    let h_uncountable := h294
    exact (inferInstance))
  let : Infinite ℝ := h295
  have _h292 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h293
    let h_uncountable := h294
    let h_infinite := h295
    exact (inferInstance))
  propLogic43 _ _ _ Shared03.fact665 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact96 : TopologyByExample.TDSpace (sp27) :=
  propLogic67 _ _ _ Shared01.fact115 Shared00.fact801 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact97 : T1Space (sp27) :=
  propLogic67 _ _ _ Shared01.fact108 Shared00.fact804 («conditional_rule.sum-t1» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact98 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic68 _ _ _ Shared00.fact795 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact99 : ¬(T2Space (sp27)) :=
  propLogic68 _ _ _ Shared00.fact805 («conditional_rule.sum-t2» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact100 : TopologyByExample.DSpace (sp27) :=
  propLogic67 _ _ _ Shared01.fact109 Shared00.fact793 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact101 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic68 _ _ _ Shared00.fact806 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact102 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic68 _ _ _ Shared00.fact799 («conditional_rule.sum-sober» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact103 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic68 _ _ _ Shared00.fact774 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact104 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic68 _ _ _ Shared00.fact797 («conditional_rule.sum-scott» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact105 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic68 _ _ _ Shared00.fact775 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact106 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic68 _ _ _ Shared00.fact777 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact107 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic67 _ _ _ Shared01.fact105 Shared00.fact786 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact108 : ¬(CompactSpace (sp27)) :=
  propLogic69 _ _ _ Shared01.fact101 («conditional_rule.sum-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact109 : LocallyCompactSpace (sp27) :=
  propLogic67 _ _ _ Shared01.fact103 Shared00.fact796 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact110 : PrespectralSpace (sp27) :=
  propLogic67 _ _ _ Shared01.fact104 Shared00.fact783 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact111 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic68 _ _ _ Shared00.fact779 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact112 : ¬(TopologicalSpace.NoetherianSpace ℕ) :=
  propLogic1 _ _ Shared01.fact101 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ)))
private theorem fact113 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic69 _ _ _ fact112 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact114 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic68 _ _ _ Shared00.fact807 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact115 : ¬(Finite (sp27)) :=
  propLogic69 _ _ _ Shared01.fact100 («conditional_rule.sum-finite» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact116 : Countable ℕ :=
  have h339 : Countable ℕ := inferInstance
  let : Countable ℕ := h339
  (by
    let X := ℕ
    let h_countable := h339
    exact (inferInstance))
private theorem fact117 : Countable (sp27) :=
  propLogic67 _ _ _ fact116 Shared00.fact790 («conditional_rule.sum-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact118 : ¬(FirstCountableTopology (sp27)) :=
  propLogic68 _ _ _ Shared00.fact794 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact119 : ¬(SecondCountableTopology (sp27)) :=
  propLogic68 _ _ _ Shared00.fact798 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact120 : ¬(BaireSpace (sp27)) :=
  propLogic68 _ _ _ Shared00.fact776 («conditional_rule.sum-baire» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact121 : T0Space (sp27) :=
  propLogic67 _ _ _ Shared01.fact114 Shared00.fact803 («conditional_rule.sum-t0» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact122 : TopologyByExample.TDSpace (sp53) :=
  propLogic70 _ _ _ Shared01.fact115 Shared03.fact769 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact123 : T1Space (sp53) :=
  propLogic70 _ _ _ Shared01.fact108 Shared03.fact753 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact124 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic57 _ _ _ Shared03.fact759 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : ¬(T2Space (sp53)) :=
  propLogic57 _ _ _ Shared03.fact783 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact126 : TopologyByExample.DSpace (sp53) :=
  propLogic70 _ _ _ Shared01.fact109 Shared03.fact754 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact127 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic57 _ _ _ Shared03.fact758 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact128 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic57 _ _ _ Shared03.fact764 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact129 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic57 _ _ _ Shared02.fact429 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact130 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic57 _ _ _ Shared01.fact18 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic57 _ _ _ Shared02.fact432 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact132 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic57 _ _ _ Shared02.fact431 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic70 _ _ _ Shared01.fact105 Shared03.fact750 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact134 : ¬(CompactSpace (sp53)) :=
  propLogic55 _ _ _ Shared01.fact101 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : LocallyCompactSpace (sp53) :=
  propLogic70 _ _ _ Shared01.fact103 Shared03.fact749 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact136 : PrespectralSpace (sp53) :=
  propLogic70 _ _ _ Shared01.fact104 Shared03.fact745 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : TopologyByExample.KCSpace ℕ :=
  propLogic3 _ _ Shared01.fact107 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
private theorem fact138 : TopologyByExample.CoherentSpace ℕ :=
  propLogic3 _ _ fact137 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
private theorem fact139 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic70 _ _ _ fact138 Shared01.fact6 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact140 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic55 _ _ _ fact112 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic57 _ _ _ Shared03.fact787 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact142 : ¬(Finite (sp53)) :=
  propLogic57 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : Countable (sp53) :=
  propLogic70 _ _ _ fact116 Shared03.fact781 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact144 : ¬(FirstCountableTopology (sp53)) :=
  propLogic57 _ _ _ Shared03.fact756 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : ¬(SecondCountableTopology (sp53)) :=
  propLogic57 _ _ _ Shared03.fact762 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : ¬(BaireSpace (sp53)) :=
  propLogic57 _ _ _ Shared03.fact738 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : T0Space (sp53) :=
  propLogic70 _ _ _ Shared01.fact114 Shared03.fact771 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : T1Space (OnePoint (ℕ)) :=
  propLogic32 _ _ Shared01.fact108 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact149 : TopologyByExample.TDSpace (OnePoint (ℕ)) :=
  propLogic3 _ _ fact148 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint (ℕ))))
private theorem fact150 : TopologyByExample.TDSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact769 fact149 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact151 : T1Space (sp45) :=
  propLogic70 _ _ _ Shared03.fact753 fact148 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact152 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic55 _ _ _ Shared03.fact759 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact153 : ¬(T2Space (sp45)) :=
  propLogic55 _ _ _ Shared03.fact783 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact154 : TopologyByExample.DSpace (OnePoint (ℕ)) :=
  propLogic3 _ _ fact148 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint (ℕ))))
private theorem fact155 : TopologyByExample.DSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact754 fact154 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact156 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic55 _ _ _ Shared03.fact758 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact157 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic55 _ _ _ Shared03.fact764 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact158 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic55 _ _ _ Shared02.fact429 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact159 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic55 _ _ _ Shared01.fact18 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact160 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic55 _ _ _ Shared02.fact432 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact161 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic55 _ _ _ Shared02.fact431 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact162 : WeaklyLocallyCompactSpace ℕ :=
  propLogic4 _ _ Shared01.fact94 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
private theorem fact163 : RegularSpace (OnePoint (ℕ)) :=
  propLogic78 _ _ _ _ Shared01.fact107 fact162 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact164 : CompactSpace (OnePoint (ℕ)) :=
  propLogic30 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact165 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact166 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic14 _ _ _ fact163 fact165 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact167 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic3 _ _ fact166 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint (ℕ))))
private theorem fact168 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact750 fact167 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact169 : CompactSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact780 fact164 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact170 : LocallyCompactSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact749 fact166 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact171 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic99 _ _ _ Shared01.fact96 fact162 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact172 : PrespectralSpace (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact171 fact166 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact173 : PrespectralSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact745 fact172 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact174 : TopologyByExample.CoherentSpace (OnePoint (ℕ)) :=
  propLogic29 _ _ _ _ _ _ _ _ _ _ Shared01.fact107 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact175 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic70 _ _ _ Shared01.fact6 fact174 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact176 : ¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ))) :=
  propLogic33 _ _ fact112 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (ℕ)))
private theorem fact177 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic57 _ _ _ fact176 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact178 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic55 _ _ _ Shared03.fact787 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact179 : ¬(Finite (sp45)) :=
  propLogic55 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact180 : Countable (OnePoint (ℕ)) :=
  propLogic32 _ _ fact116 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact181 : Countable (sp45) :=
  propLogic70 _ _ _ Shared03.fact781 fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact182 : ¬(FirstCountableTopology (sp45)) :=
  propLogic55 _ _ _ Shared03.fact756 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact183 : ¬(SecondCountableTopology (sp45)) :=
  propLogic55 _ _ _ Shared03.fact762 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact184 : ¬(BaireSpace (sp45)) :=
  propLogic55 _ _ _ Shared03.fact738 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact185 : T0Space (OnePoint (ℕ)) :=
  propLogic32 _ _ Shared01.fact114 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact186 : T0Space (sp45) :=
  propLogic70 _ _ _ Shared03.fact771 fact185 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact187 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic69 _ _ _ Shared03.fact280 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact188 : ¬(T1Space (sp0)) :=
  propLogic69 _ _ _ Shared03.fact300 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact189 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic69 _ _ _ Shared03.fact298 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact190 : ¬(T2Space (sp0)) :=
  propLogic69 _ _ _ Shared03.fact301 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact191 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact523 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact192 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic68 _ _ _ fact191 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact193 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact538 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact194 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic68 _ _ _ fact193 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact195 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact531 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact196 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic68 _ _ _ fact195 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact197 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic69 _ _ _ Shared03.fact281 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact198 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact529 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact199 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic68 _ _ _ fact198 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact200 : TopologyByExample.BSpace (sp5) :=
  propLogic70 _ _ _ Shared01.fact680 Shared02.fact507 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact201 : TopologyByExample.BSpace (sp0) :=
  propLogic67 _ _ _ Shared03.fact282 fact200 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact202 : TopologyByExample.CSpace (sp5) :=
  propLogic70 _ _ _ Shared01.fact693 Shared02.fact511 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact203 : TopologyByExample.CSpace (sp0) :=
  propLogic67 _ _ _ Shared03.fact283 fact202 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact204 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic70 _ _ _ Shared01.fact705 Shared02.fact521 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact205 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic67 _ _ _ Shared03.fact293 fact204 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact206 : ¬(CompactSpace (sp5)) :=
  propLogic55 _ _ _ Shared01.fact698 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact207 : ¬(CompactSpace (sp0)) :=
  propLogic68 _ _ _ fact206 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact208 : LocallyCompactSpace (sp5) :=
  propLogic70 _ _ _ Shared01.fact718 Shared02.fact528 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact209 : LocallyCompactSpace (sp0) :=
  propLogic67 _ _ _ Shared03.fact284 fact208 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact210 : PrespectralSpace (sp5) :=
  propLogic70 _ _ _ Shared01.fact701 Shared02.fact518 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact211 : PrespectralSpace (sp0) :=
  propLogic67 _ _ _ Shared03.fact292 fact210 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact212 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic55 _ _ _ Shared01.fact695 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact213 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic68 _ _ _ fact212 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact214 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic55 _ _ _ Shared01.fact720 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact215 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic68 _ _ _ fact214 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic69 _ _ _ Shared03.fact303 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact217 : ¬(Finite (sp0)) :=
  propLogic69 _ _ _ Shared03.fact295 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact218 : ¬(Countable (sp5)) :=
  propLogic57 _ _ _ Shared02.fact522 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact219 : ¬(Countable (sp0)) :=
  propLogic68 _ _ _ fact218 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact220 : FirstCountableTopology (sp5) :=
  propLogic70 _ _ _ Shared01.fact715 Shared02.fact526 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact221 : FirstCountableTopology (sp0) :=
  propLogic67 _ _ _ Shared03.fact297 fact220 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact222 : ¬(SecondCountableTopology (sp5)) :=
  propLogic57 _ _ _ Shared02.fact530 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact223 : ¬(SecondCountableTopology (sp0)) :=
  propLogic68 _ _ _ fact222 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact224 : ¬(BaireSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact509 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact225 : ¬(BaireSpace (sp0)) :=
  propLogic68 _ _ _ fact224 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact226 : T0Space (sp5) :=
  propLogic70 _ _ _ Shared01.fact733 Shared02.fact535 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact227 : T0Space (sp0) :=
  propLogic67 _ _ _ Shared03.fact279 fact226 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact228 : TopologyByExample.TDSpace (sp5) :=
  propLogic70 _ _ _ Shared01.fact732 Shared02.fact534 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact229 : ¬(T1Space (sp5)) :=
  propLogic57 _ _ _ Shared02.fact536 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact230 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact527 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact231 : ¬(T2Space (sp5)) :=
  propLogic57 _ _ _ Shared02.fact537 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact232 : AlexandrovDiscrete (sp5) :=
  propLogic70 _ _ _ Shared01.fact677 Shared02.fact505 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact233 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic57 _ _ _ Shared02.fact539 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact234 : ¬(Finite (sp5)) :=
  propLogic57 _ _ _ Shared02.fact524 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact235 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic55 _ _ _ Shared03.fact1103 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact236 : ¬(T1Space (sp1)) :=
  propLogic57 _ _ _ Shared02.fact536 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact237 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic57 _ _ _ Shared02.fact527 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact238 : ¬(T2Space (sp1)) :=
  propLogic57 _ _ _ Shared02.fact537 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact239 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic57 _ _ _ Shared02.fact523 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact240 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic57 _ _ _ Shared02.fact538 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact241 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic57 _ _ _ Shared02.fact531 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact242 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic55 _ _ _ Shared02.fact672 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact243 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic57 _ _ _ Shared02.fact529 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact244 : TopologyByExample.BSpace (sp1) :=
  propLogic70 _ _ _ Shared02.fact673 Shared02.fact507 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact245 : TopologyByExample.CSpace (sp1) :=
  propLogic70 _ _ _ Shared02.fact675 Shared02.fact511 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact246 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic70 _ _ _ Shared02.fact679 Shared02.fact521 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact247 : CompactSpace (sp1) :=
  propLogic70 _ _ _ Shared02.fact677 Shared02.fact516 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact248 : LocallyCompactSpace (sp1) :=
  propLogic70 _ _ _ Shared02.fact687 Shared02.fact528 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact249 : PrespectralSpace (sp1) :=
  propLogic70 _ _ _ Shared02.fact678 Shared02.fact518 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact250 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic55 _ _ _ Shared03.fact1087 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact251 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic55 _ _ _ Shared02.fact688 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact252 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic57 _ _ _ Shared02.fact539 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact253 : ¬(Finite (sp1)) :=
  propLogic57 _ _ _ Shared02.fact524 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact254 : ¬(Countable (sp1)) :=
  propLogic57 _ _ _ Shared02.fact522 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact255 : FirstCountableTopology (sp1) :=
  propLogic70 _ _ _ Shared03.fact1095 Shared02.fact526 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact256 : ¬(SecondCountableTopology (sp1)) :=
  propLogic57 _ _ _ Shared02.fact530 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact257 : ¬(BaireSpace (sp1)) :=
  propLogic57 _ _ _ Shared02.fact509 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact258 : T0Space (sp1) :=
  propLogic70 _ _ _ Shared03.fact1105 Shared02.fact535 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact259 : TopologyByExample.TDSpace (sp12) :=
  propLogic67 _ _ _ Shared03.fact768 Shared02.fact534 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact260 : ¬(T1Space (sp12)) :=
  propLogic69 _ _ _ Shared03.fact777 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact261 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic69 _ _ _ Shared02.fact388 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact262 : ¬(T2Space (sp12)) :=
  propLogic69 _ _ _ Shared02.fact399 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact263 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic68 _ _ _ Shared02.fact523 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact264 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic68 _ _ _ Shared02.fact538 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact265 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic68 _ _ _ Shared02.fact531 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact266 : AlexandrovDiscrete (sp12) :=
  propLogic67 _ _ _ Shared03.fact742 Shared02.fact505 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact267 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic68 _ _ _ Shared02.fact529 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact268 : TopologyByExample.BSpace (sp12) :=
  propLogic67 _ _ _ Shared03.fact743 Shared02.fact507 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact269 : TopologyByExample.CSpace (sp12) :=
  propLogic67 _ _ _ Shared03.fact793 Shared02.fact511 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact270 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic67 _ _ _ Shared03.fact748 Shared02.fact521 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact271 : CompactSpace (sp12) :=
  propLogic67 _ _ _ Shared03.fact796 Shared02.fact516 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact272 : LocallyCompactSpace (sp12) :=
  propLogic67 _ _ _ Shared03.fact747 Shared02.fact528 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact273 : PrespectralSpace (sp12) :=
  propLogic67 _ _ _ Shared03.fact744 Shared02.fact518 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact274 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic69 _ _ _ Shared03.fact740 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact275 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic69 _ _ _ Shared03.fact808 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact276 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic69 _ _ _ Shared02.fact401 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact277 : ¬(Finite (sp12)) :=
  propLogic69 _ _ _ Shared02.fact385 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact278 : ¬(Countable (sp12)) :=
  propLogic68 _ _ _ Shared02.fact522 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact279 : FirstCountableTopology (sp12) :=
  propLogic67 _ _ _ Shared03.fact1094 Shared02.fact526 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact280 : ¬(SecondCountableTopology (sp12)) :=
  propLogic68 _ _ _ Shared02.fact530 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact281 : ¬(BaireSpace (sp12)) :=
  propLogic68 _ _ _ Shared02.fact509 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact282 : T0Space (sp12) :=
  propLogic67 _ _ _ Shared03.fact767 Shared02.fact535 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact283 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact853 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact284 : ¬(T1Space (sp32)) :=
  propLogic57 _ _ _ Shared03.fact564 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact285 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic57 _ _ _ Shared03.fact551 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact286 : ¬(T2Space (sp32)) :=
  propLogic57 _ _ _ Shared03.fact566 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact287 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic57 _ _ _ Shared03.fact542 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact288 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic57 _ _ _ Shared03.fact550 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact289 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic57 _ _ _ Shared03.fact559 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact290 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic55 _ _ _ Shared01.fact1121 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact291 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic57 _ _ _ Shared03.fact544 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact292 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic55 _ _ _ Shared01.fact1124 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact293 : TopologyByExample.CSpace (sp32) :=
  propLogic70 _ _ _ Shared03.fact833 Shared03.fact526 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact294 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic70 _ _ _ Shared03.fact835 Shared03.fact536 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact295 : ¬(CompactSpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact829 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact296 : LocallyCompactSpace (sp32) :=
  propLogic70 _ _ _ Shared03.fact834 Shared03.fact535 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact297 : ¬(PrespectralSpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact831 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact298 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic70 _ _ _ Shared01.fact1129 Shared02.fact19 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact299 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic55 _ _ _ Shared00.fact825 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact300 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic57 _ _ _ Shared03.fact574 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact301 : ¬(Finite (sp32)) :=
  propLogic57 _ _ _ Shared03.fact545 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact302 : ¬(Countable (sp32)) :=
  propLogic57 _ _ _ Shared03.fact540 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact303 : FirstCountableTopology (sp32) :=
  propLogic70 _ _ _ Shared03.fact842 Shared03.fact547 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact304 : ¬(SecondCountableTopology (sp32)) :=
  propLogic57 _ _ _ Shared03.fact557 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact305 : ¬(BaireSpace (sp32)) :=
  propLogic55 _ _ _ Shared03.fact825 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact306 : T0Space (sp32) :=
  propLogic70 _ _ _ Shared03.fact849 Shared03.fact549 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact307 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic37 _ _ fact283 («conditional_rule.open-extension-t-d» (X := (sp32)))
private theorem fact308 : ¬(T1Space (sp14)) :=
  have h723 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h723
  have _h722 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact309 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have h727 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h727
  have _h726 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact310 : ¬(T2Space (sp14)) :=
  have h731 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h731
  have _h730 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact311 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic37 _ _ fact287 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact312 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic37 _ _ fact288 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact313 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic37 _ _ fact289 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact314 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic37 _ _ fact290 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact315 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic37 _ _ fact291 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact316 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic37 _ _ fact292 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact317 : TopologyByExample.CSpace (sp14) :=
  propLogic12 _ _ fact293 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact318 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic12 _ _ fact294 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact319 : CompactSpace (sp14) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact320 : LocallyCompactSpace (sp14) :=
  propLogic12 _ _ fact296 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact321 : ¬(PrespectralSpace (sp14)) :=
  propLogic37 _ _ fact297 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact322 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic12 _ _ fact298 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact323 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic37 _ _ fact299 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact324 : ¬(ZeroDimensionalSpace (sp14)) :=
  have h761 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h761
  have _h760 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact325 : ¬(Finite (sp14)) :=
  propLogic37 _ _ fact301 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact326 : ¬(Countable (sp14)) :=
  propLogic37 _ _ fact302 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact327 : FirstCountableTopology (sp14) :=
  propLogic12 _ _ fact303 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact328 : ¬(SecondCountableTopology (sp14)) :=
  propLogic37 _ _ fact304 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact329 : ¬(BaireSpace (sp14)) :=
  propLogic37 _ _ fact305 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact330 : T0Space (sp14) :=
  propLogic12 _ _ fact306 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact331 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic55 _ _ _ Shared03.fact280 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact332 : ¬(T1Space (sp4)) :=
  propLogic55 _ _ _ Shared03.fact300 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact333 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic55 _ _ _ Shared03.fact298 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact334 : ¬(T2Space (sp4)) :=
  propLogic55 _ _ _ Shared03.fact301 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact335 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic68 _ _ _ Shared02.fact523 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact336 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic57 _ _ _ fact335 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact337 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic68 _ _ _ Shared02.fact538 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact338 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic57 _ _ _ fact337 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact339 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic68 _ _ _ Shared02.fact531 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact340 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic57 _ _ _ fact339 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact341 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic55 _ _ _ Shared03.fact281 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact342 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic68 _ _ _ Shared02.fact529 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact343 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic57 _ _ _ fact342 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact344 : TopologyByExample.BSpace (sp16) :=
  propLogic67 _ _ _ Shared03.fact923 Shared02.fact507 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact345 : TopologyByExample.BSpace (sp4) :=
  propLogic70 _ _ _ Shared03.fact282 fact344 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact346 : TopologyByExample.CSpace (sp16) :=
  propLogic67 _ _ _ Shared03.fact924 Shared02.fact511 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact347 : TopologyByExample.CSpace (sp4) :=
  propLogic70 _ _ _ Shared03.fact283 fact346 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact348 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic67 _ _ _ Shared03.fact903 Shared02.fact521 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact349 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic70 _ _ _ Shared03.fact293 fact348 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact350 : ¬(CompactSpace (sp16)) :=
  propLogic69 _ _ _ Shared03.fact897 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact351 : ¬(CompactSpace (sp4)) :=
  propLogic57 _ _ _ fact350 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact352 : LocallyCompactSpace (sp16) :=
  propLogic67 _ _ _ Shared03.fact902 Shared02.fact528 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact353 : LocallyCompactSpace (sp4) :=
  propLogic70 _ _ _ Shared03.fact284 fact352 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact354 : PrespectralSpace (sp16) :=
  propLogic67 _ _ _ Shared02.fact58 Shared02.fact518 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact355 : PrespectralSpace (sp4) :=
  propLogic70 _ _ _ Shared03.fact292 fact354 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact356 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic67 _ _ _ Shared03.fact965 Shared02.fact514 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact357 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic70 _ _ _ Shared03.fact290 fact356 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact358 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic69 _ _ _ Shared03.fact918 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact359 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic57 _ _ _ fact358 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact360 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic55 _ _ _ Shared03.fact303 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact361 : ¬(Finite (sp4)) :=
  propLogic55 _ _ _ Shared03.fact295 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact362 : ¬(Countable (sp16)) :=
  propLogic69 _ _ _ Shared03.fact908 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact363 : ¬(Countable (sp4)) :=
  propLogic57 _ _ _ fact362 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact364 : FirstCountableTopology (sp16) :=
  propLogic67 _ _ _ Shared02.fact66 Shared02.fact526 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact365 : FirstCountableTopology (sp4) :=
  propLogic70 _ _ _ Shared03.fact297 fact364 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact366 : ¬(SecondCountableTopology (sp16)) :=
  propLogic69 _ _ _ Shared03.fact932 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact367 : ¬(SecondCountableTopology (sp4)) :=
  propLogic57 _ _ _ fact366 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact368 : ¬(BaireSpace (sp16)) :=
  propLogic68 _ _ _ Shared02.fact509 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact369 : ¬(BaireSpace (sp4)) :=
  propLogic57 _ _ _ fact368 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact370 : T0Space (sp16) :=
  propLogic67 _ _ _ Shared03.fact938 Shared02.fact535 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact371 : T0Space (sp4) :=
  propLogic70 _ _ _ Shared03.fact279 fact370 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact372 : TopologyByExample.TDSpace (sp16) :=
  propLogic67 _ _ _ Shared02.fact73 Shared02.fact534 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact373 : ¬(T1Space (sp16)) :=
  propLogic68 _ _ _ Shared02.fact536 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact374 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic68 _ _ _ Shared02.fact527 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact375 : ¬(T2Space (sp16)) :=
  propLogic68 _ _ _ Shared02.fact537 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact376 : AlexandrovDiscrete (sp16) :=
  propLogic67 _ _ _ Shared03.fact922 Shared02.fact505 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact377 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic68 _ _ _ Shared02.fact539 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact378 : ¬(Finite (sp16)) :=
  propLogic69 _ _ _ Shared03.fact896 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact379 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic55 _ _ _ Shared03.fact280 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact380 : ¬(T1Space (sp25)) :=
  propLogic55 _ _ _ Shared03.fact300 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact381 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic55 _ _ _ Shared03.fact298 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact382 : ¬(T2Space (sp25)) :=
  propLogic55 _ _ _ Shared03.fact301 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact383 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic57 _ _ _ Shared03.fact437 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact384 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic57 _ _ _ fact383 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact385 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic57 _ _ _ Shared03.fact456 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact386 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic57 _ _ _ fact385 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact387 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic57 _ _ _ Shared03.fact457 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact388 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic57 _ _ _ fact387 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact389 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic55 _ _ _ Shared03.fact281 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact390 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic70 _ _ _ Shared03.fact928 Shared03.fact1001 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact391 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic70 _ _ _ Shared03.fact299 fact390 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact392 : TopologyByExample.BSpace (sp48) :=
  propLogic70 _ _ _ Shared03.fact923 Shared03.fact1061 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact393 : TopologyByExample.BSpace (sp25) :=
  propLogic70 _ _ _ Shared03.fact282 fact392 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact394 : TopologyByExample.CSpace (sp48) :=
  propLogic70 _ _ _ Shared03.fact924 Shared03.fact1064 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact395 : TopologyByExample.CSpace (sp25) :=
  propLogic70 _ _ _ Shared03.fact283 fact394 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact396 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic70 _ _ _ Shared03.fact903 Shared03.fact433 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact397 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic70 _ _ _ Shared03.fact293 fact396 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact398 : ¬(CompactSpace (sp48)) :=
  propLogic55 _ _ _ Shared03.fact897 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact399 : ¬(CompactSpace (sp25)) :=
  propLogic57 _ _ _ fact398 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact400 : LocallyCompactSpace (sp48) :=
  propLogic70 _ _ _ Shared03.fact902 Shared03.fact432 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact401 : LocallyCompactSpace (sp25) :=
  propLogic70 _ _ _ Shared03.fact284 fact400 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact402 : PrespectralSpace (sp48) :=
  propLogic70 _ _ _ Shared02.fact58 Shared03.fact427 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact403 : PrespectralSpace (sp25) :=
  propLogic70 _ _ _ Shared03.fact292 fact402 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact404 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic70 _ _ _ Shared03.fact965 Shared03.fact1066 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact405 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic70 _ _ _ Shared03.fact290 fact404 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact406 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic55 _ _ _ Shared03.fact918 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact407 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic57 _ _ _ fact406 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact408 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic55 _ _ _ Shared03.fact303 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact409 : ¬(Finite (sp25)) :=
  propLogic55 _ _ _ Shared03.fact295 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact410 : ¬(Countable (sp48)) :=
  propLogic55 _ _ _ Shared03.fact908 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact411 : ¬(Countable (sp25)) :=
  propLogic57 _ _ _ fact410 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact412 : FirstCountableTopology (sp48) :=
  propLogic70 _ _ _ Shared02.fact66 Shared03.fact443 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact413 : FirstCountableTopology (sp25) :=
  propLogic70 _ _ _ Shared03.fact297 fact412 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact414 : ¬(SecondCountableTopology (sp48)) :=
  propLogic55 _ _ _ Shared03.fact932 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact415 : ¬(SecondCountableTopology (sp25)) :=
  propLogic57 _ _ _ fact414 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact416 : ¬(BaireSpace (sp48)) :=
  propLogic57 _ _ _ Shared03.fact417 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact417 : ¬(BaireSpace (sp25)) :=
  propLogic57 _ _ _ fact416 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact418 : T0Space (sp48) :=
  propLogic70 _ _ _ Shared03.fact938 Shared03.fact455 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact419 : T0Space (sp25) :=
  propLogic70 _ _ _ Shared03.fact279 fact418 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact420 : TopologyByExample.TDSpace (sp48) :=
  propLogic70 _ _ _ Shared02.fact73 Shared03.fact460 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact421 : ¬(T1Space (sp48)) :=
  propLogic57 _ _ _ Shared03.fact464 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact422 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic57 _ _ _ Shared02.fact962 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact423 : ¬(T2Space (sp48)) :=
  propLogic57 _ _ _ Shared02.fact973 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact424 : AlexandrovDiscrete (sp48) :=
  propLogic70 _ _ _ Shared03.fact922 Shared03.fact431 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact425 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic57 _ _ _ Shared02.fact977 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact426 : ¬(Finite (sp48)) :=
  propLogic55 _ _ _ Shared03.fact896 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact427 : TopologyByExample.TDSpace (sp55) :=
  propLogic15 _ _ _ Shared01.fact115 Shared03.fact459 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact428 : TopologyByExample.TDSpace (sp40) :=
  propLogic70 _ _ _ Shared03.fact651 fact427 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact429 : T1Space (sp55) :=
  propLogic15 _ _ _ Shared01.fact108 Shared03.fact409 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact430 : T1Space (sp40) :=
  propLogic70 _ _ _ Shared03.fact616 fact429 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic55 _ _ _ Shared03.fact647 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact432 : ¬(T2Space (sp40)) :=
  propLogic55 _ _ _ Shared03.fact661 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact433 : TopologyByExample.DSpace (sp55) :=
  propLogic15 _ _ _ Shared01.fact109 Shared03.fact726 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact434 : TopologyByExample.DSpace (sp40) :=
  propLogic70 _ _ _ Shared03.fact617 fact433 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact435 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic55 _ _ _ Shared03.fact618 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact436 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic55 _ _ _ Shared03.fact619 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact437 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic55 _ _ _ Shared03.fact614 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact438 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic55 _ _ _ Shared03.fact652 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact439 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic55 _ _ _ Shared03.fact621 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact440 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic55 _ _ _ Shared03.fact620 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact441 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic15 _ _ _ Shared01.fact105 Shared03.fact430 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact442 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic70 _ _ _ Shared03.fact636 fact441 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact443 : ¬(CompactSpace (sp55)) :=
  have h1002 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1002
  have _h1001 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1002
    exact (inferInstance))
  have _h1003 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared01.fact101 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact444 : ¬(CompactSpace (sp40)) :=
  propLogic57 _ _ _ fact443 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact445 : LocallyCompactSpace (sp55) :=
  propLogic15 _ _ _ Shared01.fact103 Shared03.fact429 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact446 : LocallyCompactSpace (sp40) :=
  propLogic70 _ _ _ Shared03.fact635 fact445 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact447 : PrespectralSpace (sp55) :=
  propLogic15 _ _ _ Shared01.fact104 Shared03.fact426 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact448 : PrespectralSpace (sp40) :=
  propLogic70 _ _ _ Shared03.fact633 fact447 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact449 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have h1017 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1017
  have _h1016 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1017
    exact (inferInstance))
  have _h1018 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ _ _ Shared03.fact420 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact450 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic57 _ _ _ fact449 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact451 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have h1024 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1024
  have _h1023 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1024
    exact (inferInstance))
  have _h1025 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact448 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact452 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic57 _ _ _ fact451 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact453 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic55 _ _ _ Shared03.fact665 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact454 : ¬(Finite (sp40)) :=
  propLogic55 _ _ _ Shared03.fact642 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact455 : ¬(Countable (sp55)) :=
  have h1035 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1035
  have _h1034 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1035
    exact (inferInstance))
  have _h1036 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact435 («conditional_rule.product-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact456 : ¬(Countable (sp40)) :=
  propLogic57 _ _ _ fact455 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact457 : FirstCountableTopology (sp55) :=
  propLogic15 _ _ _ Shared01.fact111 Shared03.fact442 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact458 : FirstCountableTopology (sp40) :=
  propLogic70 _ _ _ Shared03.fact645 fact457 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact459 : SecondCountableTopology (sp55) :=
  propLogic15 _ _ _ Shared01.fact110 Shared03.fact441 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact460 : SecondCountableTopology (sp40) :=
  propLogic70 _ _ _ Shared03.fact644 fact459 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact461 : ¬(BaireSpace (sp40)) :=
  propLogic55 _ _ _ Shared03.fact626 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact462 : T0Space (sp55) :=
  propLogic15 _ _ _ Shared01.fact114 Shared03.fact462 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact463 : T0Space (sp40) :=
  propLogic70 _ _ _ Shared03.fact657 fact462 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp55)))
private theorem fact464 : TopologyByExample.TDSpace (sp58) :=
  propLogic70 _ _ _ Shared01.fact115 Shared03.fact1149 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact465 : TopologyByExample.TDSpace (sp42) :=
  propLogic70 _ _ _ Shared03.fact651 fact464 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact466 : T1Space (sp58) :=
  propLogic70 _ _ _ Shared01.fact108 Shared03.fact1145 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact467 : T1Space (sp42) :=
  propLogic70 _ _ _ Shared03.fact616 fact466 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact468 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic55 _ _ _ Shared03.fact647 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact469 : ¬(T2Space (sp42)) :=
  propLogic55 _ _ _ Shared03.fact661 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact470 : TopologyByExample.DSpace (sp58) :=
  propLogic70 _ _ _ Shared01.fact109 Shared03.fact1161 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact471 : TopologyByExample.DSpace (sp42) :=
  propLogic70 _ _ _ Shared03.fact617 fact470 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact472 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic55 _ _ _ Shared03.fact618 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact473 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic55 _ _ _ Shared03.fact619 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact474 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic55 _ _ _ Shared03.fact614 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact475 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic55 _ _ _ Shared03.fact652 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact476 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic55 _ _ _ Shared03.fact621 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact477 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic55 _ _ _ Shared03.fact620 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact478 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic70 _ _ _ Shared01.fact105 Shared03.fact1158 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact479 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic70 _ _ _ Shared03.fact636 fact478 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact480 : ¬(CompactSpace (sp58)) :=
  propLogic55 _ _ _ Shared01.fact101 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact481 : ¬(CompactSpace (sp42)) :=
  propLogic57 _ _ _ fact480 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact482 : LocallyCompactSpace (sp58) :=
  propLogic70 _ _ _ Shared01.fact103 Shared03.fact1157 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact483 : LocallyCompactSpace (sp42) :=
  propLogic70 _ _ _ Shared03.fact635 fact482 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact484 : PrespectralSpace (sp58) :=
  propLogic70 _ _ _ Shared01.fact104 Shared03.fact1156 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact485 : PrespectralSpace (sp42) :=
  propLogic70 _ _ _ Shared03.fact633 fact484 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact486 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact1154 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact487 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic57 _ _ _ fact486 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact488 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic55 _ _ _ fact112 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact489 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic57 _ _ _ fact488 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact490 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic55 _ _ _ Shared03.fact665 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact491 : ¬(Finite (sp42)) :=
  propLogic55 _ _ _ Shared03.fact642 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact492 : Countable (sp58) :=
  propLogic70 _ _ _ fact116 Shared03.fact1160 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact493 : Countable (sp42) :=
  propLogic70 _ _ _ Shared03.fact623 fact492 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact494 : FirstCountableTopology (sp58) :=
  propLogic70 _ _ _ Shared01.fact111 Shared03.fact1162 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact495 : FirstCountableTopology (sp42) :=
  propLogic70 _ _ _ Shared03.fact645 fact494 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact496 : SecondCountableTopology (sp58) :=
  propLogic70 _ _ _ Shared01.fact110 Shared03.fact1159 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact497 : SecondCountableTopology (sp42) :=
  propLogic70 _ _ _ Shared03.fact644 fact496 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact498 : ¬(BaireSpace (sp42)) :=
  propLogic55 _ _ _ Shared03.fact626 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact499 : T0Space (sp58) :=
  propLogic70 _ _ _ Shared01.fact114 Shared03.fact1167 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact500 : T0Space (sp42) :=
  propLogic70 _ _ _ Shared03.fact657 fact499 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact501 : TopologyByExample.TDSpace (sp61) :=
  propLogic65 _ _ _ Shared03.fact651 Shared01.fact115 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact502 : T1Space (sp61) :=
  propLogic65 _ _ _ Shared03.fact616 Shared01.fact108 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact503 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic43 _ _ _ Shared03.fact647 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact504 : ¬(T2Space (sp61)) :=
  propLogic43 _ _ _ Shared03.fact661 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact505 : TopologyByExample.DSpace (sp61) :=
  propLogic65 _ _ _ Shared03.fact617 Shared01.fact109 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact506 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic43 _ _ _ Shared03.fact618 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact507 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic43 _ _ _ Shared03.fact619 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact508 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic43 _ _ _ Shared03.fact614 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact509 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic43 _ _ _ Shared03.fact652 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact510 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic43 _ _ _ Shared03.fact621 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact511 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic43 _ _ _ Shared03.fact620 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact512 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic65 _ _ _ Shared03.fact636 Shared01.fact105 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact513 : ¬(CompactSpace (sp61)) :=
  propLogic46 _ _ _ Shared01.fact101 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact514 : LocallyCompactSpace (sp61) :=
  propLogic65 _ _ _ Shared03.fact635 Shared01.fact103 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact515 : PrespectralSpace (sp61) :=
  propLogic65 _ _ _ Shared03.fact633 Shared01.fact104 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact516 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic65 _ _ _ Shared02.fact217 fact138 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact517 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic46 _ _ _ fact112 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact518 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic43 _ _ _ Shared03.fact665 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact519 : ¬(Finite (sp61)) :=
  propLogic43 _ _ _ Shared03.fact642 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact520 : Countable (sp61) :=
  propLogic65 _ _ _ Shared03.fact623 fact116 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact521 : FirstCountableTopology (sp61) :=
  propLogic65 _ _ _ Shared03.fact645 Shared01.fact111 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact522 : SecondCountableTopology (sp61) :=
  propLogic65 _ _ _ Shared03.fact644 Shared01.fact110 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact523 : ¬(BaireSpace (sp61)) :=
  propLogic43 _ _ _ Shared03.fact626 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact524 : T0Space (sp61) :=
  propLogic65 _ _ _ Shared03.fact657 Shared01.fact114 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact525 : TopologyByExample.TDSpace (sp60) :=
  propLogic65 _ _ _ Shared03.fact651 fact149 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact526 : T1Space (sp60) :=
  propLogic65 _ _ _ Shared03.fact616 fact148 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact527 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic43 _ _ _ Shared03.fact647 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact528 : ¬(T2Space (sp60)) :=
  propLogic43 _ _ _ Shared03.fact661 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact529 : TopologyByExample.DSpace (sp60) :=
  propLogic65 _ _ _ Shared03.fact617 fact154 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact530 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic43 _ _ _ Shared03.fact618 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact531 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic43 _ _ _ Shared03.fact619 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact532 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic43 _ _ _ Shared03.fact614 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact533 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic43 _ _ _ Shared03.fact652 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact534 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic43 _ _ _ Shared03.fact621 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact535 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic43 _ _ _ Shared03.fact620 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact536 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic65 _ _ _ Shared03.fact636 fact167 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact537 : CompactSpace (sp60) :=
  propLogic65 _ _ _ Shared03.fact630 fact164 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact538 : LocallyCompactSpace (sp60) :=
  propLogic65 _ _ _ Shared03.fact635 fact166 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact539 : PrespectralSpace (sp60) :=
  propLogic65 _ _ _ Shared03.fact633 fact172 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact540 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic65 _ _ _ Shared02.fact217 fact174 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact541 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic46 _ _ _ fact176 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact542 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic43 _ _ _ Shared03.fact665 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact543 : ¬(Finite (sp60)) :=
  propLogic43 _ _ _ Shared03.fact642 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact544 : Countable (sp60) :=
  propLogic65 _ _ _ Shared03.fact623 fact180 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1218 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h1217 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic100 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact116 Shared01.fact94 h1218
    exact h1217
private theorem fact546 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact116 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
private theorem fact547 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ fact546 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
private theorem fact548 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic32 _ _ fact547 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact549 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h1225 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h1216 : FirstCountableTopology (OnePoint (ℕ)) := propLogic5 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact545 fact548 h1225
    exact h1216
private theorem fact550 : FirstCountableTopology (sp60) :=
  propLogic65 _ _ _ Shared03.fact645 fact549 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact551 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic101 _ _ _ _ _ _ _ _ Shared01.fact94 fact116 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact552 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic4 _ _ fact551 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact553 : SecondCountableTopology (sp60) :=
  propLogic65 _ _ _ Shared03.fact644 fact552 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact554 : ¬(BaireSpace (sp60)) :=
  propLogic43 _ _ _ Shared03.fact626 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact555 : T0Space (sp60) :=
  propLogic65 _ _ _ Shared03.fact657 fact185 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact556 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact557 : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic12 _ _ Shared03.fact632 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact558 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic57 _ _ _ Shared02.fact768 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact559 : ¬(T1Space (sp17)) :=
  propLogic57 _ _ _ Shared02.fact771 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact560 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic57 _ _ _ Shared02.fact764 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact561 : ¬(TopologyByExample.SoberSpace (sp59)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
private theorem fact562 : ¬(T2Space (sp59)) :=
  propLogic1 _ _ fact561 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp59)))
private theorem fact563 : ¬(T2Space (sp17)) :=
  propLogic55 _ _ _ fact562 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact564 : T1Space (sp59) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
private theorem fact565 : TopologyByExample.DSpace (sp59) :=
  propLogic3 _ _ fact564 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp59)))
private theorem fact566 : TopologyByExample.DSpace (sp17) :=
  propLogic70 _ _ _ fact565 Shared02.fact761 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact567 : TopologyByExample.AnticompactSpace (sp59) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact568 : TopologyByExample.KCSpace (sp59) :=
  propLogic19 _ _ _ fact567 fact564 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (sp59)))
private theorem fact569 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic4 _ _ fact568 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp59)))
private theorem fact570 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic70 _ _ _ fact569 Shared02.fact774 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact571 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic55 _ _ _ fact561 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact572 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp59)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem fact573 : ¬(DiscreteTopology (sp59)) :=
  propLogic1 _ _ fact572 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (sp59)))
private theorem fact574 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic17 _ _ _ fact564 fact573 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp59)))
private theorem fact575 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic55 _ _ _ fact574 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact576 : TopologyByExample.TDSpace (sp59) :=
  propLogic3 _ _ fact564 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp59)))
private theorem fact577 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic10 _ _ _ fact576 fact574 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp59)))
private theorem fact578 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic55 _ _ _ fact577 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact579 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic23 _ _ _ fact565 fact561 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (sp59)))
private theorem fact580 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic0 _ _ fact579 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp59)))
private theorem fact581 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic55 _ _ _ fact580 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact582 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic55 _ _ _ fact579 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact583 : T0Space (sp59) :=
  propLogic3 _ _ fact564 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (sp59)))
private theorem fact584 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic102 _ _ _ _ fact583 fact569 fact561 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (sp59)))
private theorem fact585 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic55 _ _ _ fact584 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact586 : ¬(Finite (sp59)) :=
  propLogic1 _ _ fact572 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp59)))
private theorem fact587 : ¬(CompactSpace (sp59)) :=
  propLogic50 _ _ _ fact567 fact586 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (sp59)))
private theorem fact588 : ¬(CompactSpace (sp17)) :=
  propLogic55 _ _ _ fact587 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact589 : ¬(WeaklyLocallyCompactSpace (sp59)) :=
  propLogic103 _ _ _ _ fact567 fact564 fact573 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (sp59)))
private theorem fact590 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic0 _ _ fact589 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp59)))
private theorem fact591 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic55 _ _ _ fact590 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact592 : ¬(PrespectralSpace (sp59)) :=
  propLogic0 _ _ fact590 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp59)))
private theorem fact593 : ¬(PrespectralSpace (sp17)) :=
  propLogic55 _ _ _ fact592 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact594 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic57 _ _ _ Shared02.fact756 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact595 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic22 _ _ _ fact568 fact586 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (sp59)))
private theorem fact596 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic55 _ _ _ fact595 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact597 : ¬(TotallySeparatedSpace (sp59)) :=
  propLogic1 _ _ fact562 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp59)))
private theorem fact598 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic6 _ _ _ fact583 fact597 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (sp59)))
private theorem fact599 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic55 _ _ _ fact598 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact600 : ¬(Finite (sp17)) :=
  propLogic55 _ _ _ fact586 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact601 : ¬(TopologicalSpace.SeparableSpace (sp59)) :=
  have h1324 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1324
  (by
    let X := ℝ
    let h_uncountable := h1324
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
private theorem fact602 : ¬(Countable (sp59)) :=
  propLogic0 _ _ fact601 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp59)))
private theorem fact603 : ¬(Countable (sp17)) :=
  propLogic55 _ _ _ fact602 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact604 : TopologyByExample.SequentiallyDiscreteSpace (sp59) :=
  propLogic19 _ _ _ fact567 fact564 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (sp59)))
private theorem fact605 : ¬(FrechetUrysohnSpace (sp59)) :=
  propLogic10 _ _ _ fact604 fact573 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (sp59)))
private theorem fact606 : ¬(FirstCountableTopology (sp59)) :=
  propLogic0 _ _ fact605 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp59)))
private theorem fact607 : ¬(FirstCountableTopology (sp17)) :=
  propLogic55 _ _ _ fact606 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact608 : ¬(SecondCountableTopology (sp59)) :=
  propLogic0 _ _ fact601 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (sp59)))
private theorem fact609 : ¬(SecondCountableTopology (sp17)) :=
  propLogic55 _ _ _ fact608 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact610 : BaireSpace (sp59) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
private theorem fact611 : BaireSpace (sp17) :=
  propLogic70 _ _ _ fact610 Shared02.fact755 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact612 : T0Space (sp17) :=
  propLogic70 _ _ _ fact583 Shared02.fact769 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact613 : TopologyByExample.TDSpace (sp38) :=
  propLogic70 _ _ _ Shared02.fact733 fact576 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact614 : TopologyByExample.TDSpace (sp19) :=
  propLogic12 _ _ fact613 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact615 : ¬(T1Space (sp19)) :=
  have h1349 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1349
  have _h1348 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact616 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have h1353 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1353
  have _h1352 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact617 : ¬(T2Space (sp19)) :=
  have h1357 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1357
  have _h1356 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact618 : TopologyByExample.DSpace (sp38) :=
  propLogic70 _ _ _ Shared02.fact723 fact565 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact619 : TopologyByExample.DSpace (sp19) :=
  propLogic12 _ _ fact618 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact620 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic70 _ _ _ Shared00.fact979 fact569 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact621 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic12 _ _ fact620 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact622 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic57 _ _ _ fact561 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact623 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic37 _ _ fact622 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact624 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic57 _ _ _ fact574 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact625 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic94 _ _ fact624 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact626 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic57 _ _ _ fact577 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact627 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic95 _ _ _ fact626 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact628 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic57 _ _ _ fact580 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact629 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic37 _ _ fact628 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact630 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic57 _ _ _ fact579 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact631 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic37 _ _ fact630 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact632 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic57 _ _ _ fact584 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact633 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic37 _ _ fact632 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact634 : ¬(CompactSpace (sp38)) :=
  propLogic57 _ _ _ fact587 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact635 : ¬(CompactSpace (sp19)) :=
  propLogic37 _ _ fact634 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact636 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic57 _ _ _ fact590 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact637 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic37 _ _ fact636 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact638 : ¬(PrespectralSpace (sp38)) :=
  propLogic57 _ _ _ fact592 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact639 : ¬(PrespectralSpace (sp19)) :=
  propLogic37 _ _ fact638 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact640 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic55 _ _ _ Shared02.fact710 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact641 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic37 _ _ fact640 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact642 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic57 _ _ _ fact595 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact643 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic37 _ _ fact642 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact644 : ¬(ZeroDimensionalSpace (sp19)) :=
  have h1413 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1413
  have _h1412 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact645 : ¬(Finite (sp38)) :=
  propLogic57 _ _ _ fact586 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact646 : ¬(Finite (sp19)) :=
  propLogic37 _ _ fact645 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact647 : ¬(Countable (sp38)) :=
  propLogic57 _ _ _ fact602 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact648 : ¬(Countable (sp19)) :=
  propLogic37 _ _ fact647 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact649 : ¬(FirstCountableTopology (sp38)) :=
  propLogic57 _ _ _ fact606 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact650 : ¬(FirstCountableTopology (sp19)) :=
  propLogic37 _ _ fact649 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact651 : ¬(SecondCountableTopology (sp38)) :=
  propLogic57 _ _ _ fact608 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact652 : ¬(SecondCountableTopology (sp19)) :=
  propLogic37 _ _ fact651 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact653 : BaireSpace (sp19) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact654 : T0Space (sp38) :=
  propLogic70 _ _ _ Shared02.fact745 fact583 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact655 : T0Space (sp19) :=
  propLogic12 _ _ fact654 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact656 : T1Space (sp38) :=
  propLogic70 _ _ _ Shared02.fact722 fact564 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact657 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic55 _ _ _ Shared00.fact976 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact658 : ¬(T2Space (sp38)) :=
  propLogic57 _ _ _ fact562 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact659 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic57 _ _ _ fact598 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact660 : BaireSpace (sp38) :=
  propLogic70 _ _ _ Shared02.fact749 fact610 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp59)))
private theorem fact661 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic37 _ _ fact558 («conditional_rule.open-extension-t-d» (X := (sp17)))
private theorem fact662 : ¬(T1Space (sp7)) :=
  have h1452 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1452
  have h1451 : Nonempty (sp59) := (by
    let X := ℝ
    let h_uncountable := h1452
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (sp59) := h1451
  have _h1450 : Nonempty (sp17) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp17)))
private theorem fact663 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have h1457 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1457
  have h1456 : Nonempty (sp59) := (by
    let X := ℝ
    let h_uncountable := h1457
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (sp59) := h1456
  have _h1455 : Nonempty (sp17) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp17)))
private theorem fact664 : ¬(T2Space (sp7)) :=
  have h1462 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1462
  have h1461 : Nonempty (sp59) := (by
    let X := ℝ
    let h_uncountable := h1462
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (sp59) := h1461
  have _h1460 : Nonempty (sp17) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp17)))
private theorem fact665 : TopologyByExample.DSpace (sp7) :=
  propLogic12 _ _ fact566 («conditional_rule.open-extension-d-space» (X := (sp17)))
private theorem fact666 : TopologyByExample.WellFilteredSpace (sp7) :=
  propLogic12 _ _ fact570 («conditional_rule.open-extension-well-filtered» (X := (sp17)))
private theorem fact667 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic37 _ _ fact571 («conditional_rule.open-extension-sober» (X := (sp17)))
private theorem fact668 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic37 _ _ fact575 («conditional_rule.open-extension-alexandrov» (X := (sp17)))
private theorem fact669 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic37 _ _ fact578 («conditional_rule.open-extension-scott» (X := (sp17)))
private theorem fact670 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic37 _ _ fact581 («conditional_rule.open-extension-b-space» (X := (sp17)))
private theorem fact671 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic37 _ _ fact582 («conditional_rule.open-extension-c-space» (X := (sp17)))
private theorem fact672 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic37 _ _ fact585 («conditional_rule.open-extension-core-compact» (X := (sp17)))
private theorem fact673 : CompactSpace (sp7) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp17)))
private theorem fact674 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic37 _ _ fact591 («conditional_rule.open-extension-locally-compact» (X := (sp17)))
private theorem fact675 : ¬(PrespectralSpace (sp7)) :=
  propLogic37 _ _ fact593 («conditional_rule.open-extension-compact-open-basis» (X := (sp17)))
private theorem fact676 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic37 _ _ fact594 («conditional_rule.open-extension-coherent» (X := (sp17)))
private theorem fact677 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic37 _ _ fact596 («conditional_rule.open-extension-noetherian» (X := (sp17)))
private theorem fact678 : ¬(ZeroDimensionalSpace (sp7)) :=
  have h1493 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1493
  have h1492 : Nonempty (sp59) := (by
    let X := ℝ
    let h_uncountable := h1493
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (sp59) := h1492
  have _h1491 : Nonempty (sp17) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact679 : ¬(Finite (sp7)) :=
  propLogic37 _ _ fact600 («conditional_rule.open-extension-finite» (X := (sp17)))
private theorem fact680 : ¬(Countable (sp7)) :=
  propLogic37 _ _ fact603 («conditional_rule.open-extension-countable» (X := (sp17)))
private theorem fact681 : ¬(FirstCountableTopology (sp7)) :=
  propLogic37 _ _ fact607 («conditional_rule.open-extension-first-countable» (X := (sp17)))
private theorem fact682 : ¬(SecondCountableTopology (sp7)) :=
  propLogic37 _ _ fact609 («conditional_rule.open-extension-second-countable» (X := (sp17)))
private theorem fact683 : BaireSpace (sp7) :=
  propLogic12 _ _ fact611 («conditional_rule.open-extension-baire» (X := (sp17)))
private theorem fact684 : T0Space (sp7) :=
  propLogic12 _ _ fact612 («conditional_rule.open-extension-t0» (X := (sp17)))
private theorem fact685 : TopologyByExample.TDSpace (sp21) :=
  propLogic12 _ _ fact613 («conditional_rule.open-extension-t-d» (X := (sp38)))
private theorem fact686 : ¬(T1Space (sp21)) :=
  have h1511 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1511
  have _h1510 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact687 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have h1515 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1515
  have _h1514 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact688 : ¬(T2Space (sp21)) :=
  have h1519 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1519
  have _h1518 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact689 : TopologyByExample.DSpace (sp21) :=
  propLogic12 _ _ fact618 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact690 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic12 _ _ fact620 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact691 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic37 _ _ fact622 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact692 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic37 _ _ fact624 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact693 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic37 _ _ fact626 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact694 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic37 _ _ fact628 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact695 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic37 _ _ fact630 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact696 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic37 _ _ fact632 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact697 : CompactSpace (sp21) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact698 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic37 _ _ fact636 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact699 : ¬(PrespectralSpace (sp21)) :=
  propLogic37 _ _ fact638 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact700 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic37 _ _ fact640 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact701 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic37 _ _ fact642 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact702 : ¬(ZeroDimensionalSpace (sp21)) :=
  have h1549 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1549
  have _h1548 : Nonempty (sp38) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact703 : ¬(Finite (sp21)) :=
  propLogic37 _ _ fact645 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact704 : ¬(Countable (sp21)) :=
  propLogic37 _ _ fact647 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact705 : ¬(FirstCountableTopology (sp21)) :=
  propLogic37 _ _ fact649 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact706 : ¬(SecondCountableTopology (sp21)) :=
  propLogic37 _ _ fact651 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact707 : BaireSpace (sp21) :=
  propLogic12 _ _ fact660 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact708 : T0Space (sp21) :=
  propLogic12 _ _ fact654 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact709 : TopologyByExample.TDSpace (sp11) :=
  propLogic12 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact710 : ¬(T1Space (sp11)) :=
  have h1567 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1567
  have _h1566 : Nonempty (sp29) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact711 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have h1571 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1571
  have _h1570 : Nonempty (sp29) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact712 : ¬(T2Space (sp11)) :=
  have h1575 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1575
  have _h1574 : Nonempty (sp29) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact713 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic37 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact714 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic37 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact715 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic37 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact716 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic94 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact717 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic95 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact718 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic37 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact719 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic37 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact720 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic12 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact721 : CompactSpace (sp11) :=
  propLogic12 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact722 : LocallyCompactSpace (sp11) :=
  propLogic12 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact723 : ¬(PrespectralSpace (sp11)) :=
  propLogic37 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact724 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic37 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact725 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic37 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact726 : ¬(ZeroDimensionalSpace (sp11)) :=
  have h1605 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1605
  have _h1604 : Nonempty (sp29) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact727 : ¬(Finite (sp11)) :=
  propLogic37 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact728 : ¬(Countable (sp11)) :=
  propLogic37 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact729 : ¬(FirstCountableTopology (sp11)) :=
  propLogic37 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact730 : ¬(SecondCountableTopology (sp11)) :=
  propLogic37 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact731 : BaireSpace (sp11) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact732 : T0Space (sp11) :=
  propLogic12 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact733 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic68 _ _ _ Shared03.fact695 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact734 : ¬(T1Space (sp30)) :=
  propLogic68 _ _ _ Shared03.fact698 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact735 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic68 _ _ _ Shared03.fact689 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact736 : ¬(T2Space (sp30)) :=
  propLogic68 _ _ _ Shared03.fact699 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact737 : TopologyByExample.DSpace (sp30) :=
  propLogic67 _ _ _ Shared02.fact723 Shared03.fact686 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact738 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic68 _ _ _ Shared03.fact700 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact739 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic68 _ _ _ Shared03.fact693 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact740 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic68 _ _ _ Shared03.fact667 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact741 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic68 _ _ _ Shared03.fact691 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact742 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic68 _ _ _ Shared03.fact668 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact743 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic68 _ _ _ Shared03.fact675 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact744 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic67 _ _ _ Shared01.fact782 Shared03.fact682 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact745 : CompactSpace (sp30) :=
  propLogic67 _ _ _ Shared01.fact778 Shared03.fact679 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact746 : LocallyCompactSpace (sp30) :=
  propLogic67 _ _ _ Shared01.fact781 Shared03.fact690 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact747 : ¬(PrespectralSpace (sp30)) :=
  propLogic69 _ _ _ Shared02.fact734 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact748 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic69 _ _ _ Shared02.fact710 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact749 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic69 _ _ _ Shared00.fact977 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact750 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic68 _ _ _ Shared03.fact701 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact751 : ¬(Finite (sp30)) :=
  propLogic68 _ _ _ Shared03.fact687 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact752 : ¬(Countable (sp30)) :=
  propLogic68 _ _ _ Shared03.fact683 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact753 : ¬(FirstCountableTopology (sp30)) :=
  propLogic68 _ _ _ Shared03.fact688 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact754 : ¬(SecondCountableTopology (sp30)) :=
  propLogic68 _ _ _ Shared03.fact692 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact755 : BaireSpace (sp30) :=
  propLogic67 _ _ _ Shared02.fact749 Shared03.fact674 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact756 : T0Space (sp30) :=
  propLogic67 _ _ _ Shared02.fact745 Shared03.fact696 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact757 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic69 _ _ _ Shared03.fact694 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact758 : ¬(T1Space (sp24)) :=
  propLogic69 _ _ _ Shared03.fact697 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact759 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic68 _ _ _ Shared01.fact554 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact760 : ¬(T2Space (sp24)) :=
  propLogic68 _ _ _ Shared01.fact568 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact761 : TopologyByExample.DSpace (sp24) :=
  propLogic67 _ _ _ Shared03.fact685 Shared01.fact550 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact762 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic68 _ _ _ Shared01.fact569 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact763 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic68 _ _ _ Shared01.fact562 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact764 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic68 _ _ _ Shared01.fact531 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact765 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic68 _ _ _ Shared01.fact557 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact766 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic68 _ _ _ Shared01.fact532 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact767 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic68 _ _ _ Shared01.fact537 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact768 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic67 _ _ _ Shared03.fact681 Shared01.fact546 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact769 : CompactSpace (sp24) :=
  propLogic67 _ _ _ Shared03.fact678 Shared01.fact540 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact770 : LocallyCompactSpace (sp24) :=
  propLogic67 _ _ _ Shared03.fact671 Shared01.fact555 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact771 : PrespectralSpace (sp24) :=
  propLogic67 _ _ _ Shared03.fact670 Shared01.fact543 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact772 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic68 _ _ _ Shared01.fact538 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact773 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic68 _ _ _ Shared01.fact556 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact774 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic68 _ _ _ Shared01.fact570 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact775 : ¬(Finite (sp24)) :=
  propLogic68 _ _ _ Shared01.fact551 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact776 : ¬(Countable (sp24)) :=
  propLogic68 _ _ _ Shared01.fact547 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact777 : ¬(FirstCountableTopology (sp24)) :=
  propLogic68 _ _ _ Shared01.fact553 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact778 : ¬(SecondCountableTopology (sp24)) :=
  propLogic68 _ _ _ Shared01.fact559 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact779 : BaireSpace (sp24) :=
  propLogic67 _ _ _ Shared00.fact832 Shared01.fact536 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact780 : T0Space (sp24) :=
  propLogic67 _ _ _ Shared03.fact684 Shared01.fact566 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact781 : ¬(AlexandrovDiscrete (sp41)) :=
  have h1717 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1718 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1717
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1718
  have h1719 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1717
    let h_uncountable := h1718
    exact (inferInstance))
  let : Infinite ℝ := h1719
  have _h1716 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1717
    let h_uncountable := h1718
    let h_infinite := h1719
    exact (inferInstance))
  have _h1720 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ Shared03.fact42 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact782 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  have h1724 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1725 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1724
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1725
  have h1726 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1724
    let h_uncountable := h1725
    exact (inferInstance))
  let : Infinite ℝ := h1726
  have _h1723 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1724
    let h_uncountable := h1725
    let h_infinite := h1726
    exact (inferInstance))
  have _h1727 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic45 _ _ _ _ _ Shared03.fact63 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact783 : ¬(TopologyByExample.BSpace (sp41)) :=
  have h1731 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1732 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1731
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1732
  have h1733 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1731
    let h_uncountable := h1732
    exact (inferInstance))
  let : Infinite ℝ := h1733
  have _h1730 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1731
    let h_uncountable := h1732
    let h_infinite := h1733
    exact (inferInstance))
  have _h1734 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ Shared03.fact48 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact784 : ¬(TopologyByExample.CSpace (sp41)) :=
  have h1738 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1739 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1738
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1739
  have h1740 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1738
    let h_uncountable := h1739
    exact (inferInstance))
  let : Infinite ℝ := h1740
  have _h1737 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1738
    let h_uncountable := h1739
    let h_infinite := h1740
    exact (inferInstance))
  have _h1741 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ Shared03.fact47 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact785 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  have h1745 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1746 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1745
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1746
  have h1747 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1745
    let h_uncountable := h1746
    exact (inferInstance))
  let : Infinite ℝ := h1747
  have _h1744 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1745
    let h_uncountable := h1746
    let h_infinite := h1747
    exact (inferInstance))
  have _h1748 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic46 _ _ _ Shared03.fact554 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact786 : ¬(Finite (sp41)) :=
  have h1752 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1753 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1752
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1753
  have h1754 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1752
    let h_uncountable := h1753
    exact (inferInstance))
  let : Infinite ℝ := h1754
  have _h1751 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1752
    let h_uncountable := h1753
    let h_infinite := h1754
    exact (inferInstance))
  have _h1755 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ Shared03.fact60 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact787 : ¬(SecondCountableTopology (sp41)) :=
  have _h1758 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic33 _ _ Shared03.fact59 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact788 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic55 _ _ _ Shared03.fact694 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact789 : ¬(T1Space (sp34)) :=
  propLogic55 _ _ _ Shared03.fact697 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact790 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic55 _ _ _ Shared02.fact763 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact791 : ¬(T2Space (sp34)) :=
  propLogic57 _ _ _ fact562 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact792 : TopologyByExample.DSpace (sp34) :=
  propLogic70 _ _ _ Shared03.fact685 fact565 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact793 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic70 _ _ _ Shared03.fact673 fact569 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact794 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic57 _ _ _ fact561 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact795 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic57 _ _ _ fact574 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact796 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic57 _ _ _ fact577 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact797 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic57 _ _ _ fact580 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact798 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic57 _ _ _ fact579 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact799 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic57 _ _ _ fact584 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact800 : ¬(CompactSpace (sp34)) :=
  propLogic57 _ _ _ fact587 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact801 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic57 _ _ _ fact590 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact802 : ¬(PrespectralSpace (sp34)) :=
  propLogic57 _ _ _ fact592 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact803 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic3 _ _ fact568 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp59)))
private theorem fact804 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic70 _ _ _ Shared00.fact833 fact803 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact805 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic57 _ _ _ fact595 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact806 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic57 _ _ _ fact598 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact807 : ¬(Finite (sp34)) :=
  propLogic57 _ _ _ fact586 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact808 : ¬(Countable (sp34)) :=
  propLogic57 _ _ _ fact602 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact809 : ¬(FirstCountableTopology (sp34)) :=
  propLogic57 _ _ _ fact606 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact810 : ¬(SecondCountableTopology (sp34)) :=
  propLogic57 _ _ _ fact608 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact811 : BaireSpace (sp34) :=
  propLogic70 _ _ _ Shared00.fact832 fact610 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact812 : T0Space (sp34) :=
  propLogic70 _ _ _ Shared03.fact684 fact583 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp59)))
private theorem fact813 : TopologyByExample.TDSpace (sp37) :=
  propLogic32 _ _ fact576 («conditional_rule.closed-extension-t-d» (X := (sp59)))
private theorem fact814 : ¬(T1Space (sp37)) :=
  have h1814 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1814
  have _h1813 : Nonempty (sp59) := (by
    let X := ℝ
    let h_uncountable := h1814
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact815 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have h1818 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1818
  have _h1817 : Nonempty (sp59) := (by
    let X := ℝ
    let h_uncountable := h1818
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact816 : ¬(T2Space (sp37)) :=
  have h1822 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1822
  have _h1821 : Nonempty (sp59) := (by
    let X := ℝ
    let h_uncountable := h1822
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact817 : TopologyByExample.DSpace (sp37) :=
  propLogic32 _ _ fact565 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact818 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic32 _ _ fact569 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact819 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic79 _ _ fact561 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact820 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic33 _ _ fact574 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact821 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic96 _ _ _ fact577 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact822 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic79 _ _ fact580 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact823 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic79 _ _ fact579 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact824 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic79 _ _ fact584 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact825 : ¬(CompactSpace (sp37)) :=
  propLogic79 _ _ fact587 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact826 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic79 _ _ fact590 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact827 : ¬(PrespectralSpace (sp37)) :=
  propLogic79 _ _ fact592 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact828 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic32 _ _ fact803 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact829 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic79 _ _ fact595 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact830 : ¬(ZeroDimensionalSpace (sp37)) :=
  have h1852 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1852
  have _h1851 : Nonempty (sp59) := (by
    let X := ℝ
    let h_uncountable := h1852
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact831 : ¬(Finite (sp37)) :=
  propLogic79 _ _ fact586 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact832 : ¬(Countable (sp37)) :=
  propLogic79 _ _ fact602 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact833 : ¬(FirstCountableTopology (sp37)) :=
  propLogic79 _ _ fact606 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact834 : ¬(SecondCountableTopology (sp37)) :=
  propLogic79 _ _ fact608 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact835 : BaireSpace (sp37) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact836 : T0Space (sp37) :=
  propLogic32 _ _ fact583 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact837 : TopologyByExample.TDSpace (sp33) :=
  propLogic65 _ _ _ Shared00.fact286 fact576 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact838 : T1Space (sp33) :=
  propLogic65 _ _ _ Shared00.fact279 fact564 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact839 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic43 _ _ _ Shared00.fact282 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact840 : ¬(T2Space (sp33)) :=
  propLogic46 _ _ _ fact562 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact841 : TopologyByExample.DSpace (sp33) :=
  propLogic65 _ _ _ Shared00.fact280 fact565 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact842 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic65 _ _ _ Shared00.fact290 fact569 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact843 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic46 _ _ _ fact561 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact844 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic46 _ _ _ fact574 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact845 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic46 _ _ _ fact577 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact846 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic46 _ _ _ fact580 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact847 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic46 _ _ _ fact579 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact848 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic46 _ _ _ fact584 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact849 : ¬(CompactSpace (sp33)) :=
  propLogic46 _ _ _ fact587 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact850 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic46 _ _ _ fact590 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact851 : ¬(PrespectralSpace (sp33)) :=
  propLogic46 _ _ _ fact592 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact852 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic65 _ _ _ Shared00.fact266 fact803 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact853 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic46 _ _ _ fact595 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact854 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic46 _ _ _ fact598 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact855 : ¬(Finite (sp33)) :=
  propLogic46 _ _ _ fact586 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact856 : ¬(Countable (sp33)) :=
  propLogic46 _ _ _ fact602 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact857 : ¬(FirstCountableTopology (sp33)) :=
  propLogic46 _ _ _ fact606 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact858 : ¬(SecondCountableTopology (sp33)) :=
  propLogic46 _ _ _ fact608 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact859 : BaireSpace (sp33) :=
  propLogic65 _ _ _ Shared00.fact264 fact610 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact860 : T0Space (sp33) :=
  propLogic65 _ _ _ Shared00.fact288 fact583 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp59)))
private theorem fact861 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic37 _ _ fact788 («conditional_rule.open-extension-t-d» (X := (sp34)))
private theorem fact862 : ¬(T1Space (sp18)) :=
  have h1918 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h1918
  have _h1917 : Nonempty (sp34) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact863 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have h1922 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h1922
  have _h1921 : Nonempty (sp34) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact864 : ¬(T2Space (sp18)) :=
  have h1926 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h1926
  have _h1925 : Nonempty (sp34) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact865 : TopologyByExample.DSpace (sp18) :=
  propLogic12 _ _ fact792 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact866 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic12 _ _ fact793 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact867 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic37 _ _ fact794 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact868 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic37 _ _ fact795 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact869 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic37 _ _ fact796 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact870 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic37 _ _ fact797 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact871 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic37 _ _ fact798 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact872 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic37 _ _ fact799 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact873 : CompactSpace (sp18) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact874 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic37 _ _ fact801 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact875 : ¬(PrespectralSpace (sp18)) :=
  propLogic37 _ _ fact802 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact876 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic12 _ _ fact804 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact877 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic37 _ _ fact805 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact878 : ¬(ZeroDimensionalSpace (sp18)) :=
  have h1956 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h1956
  have _h1955 : Nonempty (sp34) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact879 : ¬(Finite (sp18)) :=
  propLogic37 _ _ fact807 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact880 : ¬(Countable (sp18)) :=
  propLogic37 _ _ fact808 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact881 : ¬(FirstCountableTopology (sp18)) :=
  propLogic37 _ _ fact809 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact882 : ¬(SecondCountableTopology (sp18)) :=
  propLogic37 _ _ fact810 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact883 : BaireSpace (sp18) :=
  propLogic12 _ _ fact811 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact884 : T0Space (sp18) :=
  propLogic12 _ _ fact812 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact885 : TopologyByExample.TDSpace (sp39) :=
  propLogic12 _ _ fact576 («conditional_rule.open-extension-t-d» (X := (sp59)))
private theorem fact886 : ¬(T1Space (sp39)) :=
  have h1974 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1974
  have _h1973 : Nonempty (sp59) := (by
    let X := ℝ
    let h_uncountable := h1974
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact887 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have h1978 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1978
  have _h1977 : Nonempty (sp59) := (by
    let X := ℝ
    let h_uncountable := h1978
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact888 : ¬(T2Space (sp39)) :=
  have h1982 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1982
  have _h1981 : Nonempty (sp59) := (by
    let X := ℝ
    let h_uncountable := h1982
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact889 : TopologyByExample.DSpace (sp39) :=
  propLogic12 _ _ fact565 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact890 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic12 _ _ fact569 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact891 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic37 _ _ fact561 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact892 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic37 _ _ fact574 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact893 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic37 _ _ fact577 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact894 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic37 _ _ fact580 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact895 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic37 _ _ fact579 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact896 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic37 _ _ fact584 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact897 : CompactSpace (sp39) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact898 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic37 _ _ fact590 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact899 : ¬(PrespectralSpace (sp39)) :=
  propLogic37 _ _ fact592 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact900 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic12 _ _ fact803 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact901 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic37 _ _ fact595 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact902 : ¬(ZeroDimensionalSpace (sp39)) :=
  have h2012 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2012
  have _h2011 : Nonempty (sp59) := (by
    let X := ℝ
    let h_uncountable := h2012
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact903 : ¬(Finite (sp39)) :=
  propLogic37 _ _ fact586 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact904 : ¬(Countable (sp39)) :=
  propLogic37 _ _ fact602 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact905 : ¬(FirstCountableTopology (sp39)) :=
  propLogic37 _ _ fact606 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact906 : ¬(SecondCountableTopology (sp39)) :=
  propLogic37 _ _ fact608 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact907 : BaireSpace (sp39) :=
  propLogic12 _ _ fact610 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact908 : T0Space (sp39) :=
  propLogic12 _ _ fact583 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact909 : TopologyByExample.TDSpace (sp2) :=
  propLogic12 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact910 : ¬(T1Space (sp2)) :=
  have h2031 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2031
  have h2030 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2030
  have _h2029 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact911 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have h2036 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2036
  have h2035 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2035
  have _h2034 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact912 : ¬(T2Space (sp2)) :=
  have h2041 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2041
  have h2040 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2040
  have _h2039 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact913 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic37 _ _ fact28 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact914 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic37 _ _ fact29 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact915 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic37 _ _ fact30 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact916 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic94 _ _ fact31 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact917 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic95 _ _ _ fact32 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact918 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic37 _ _ fact33 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact919 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic37 _ _ fact34 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact920 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic12 _ _ fact35 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact921 : CompactSpace (sp2) :=
  propLogic12 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact922 : LocallyCompactSpace (sp2) :=
  propLogic12 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact923 : PrespectralSpace (sp2) :=
  propLogic12 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact924 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic12 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact925 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic37 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact926 : ¬(ZeroDimensionalSpace (sp2)) :=
  have h2072 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2072
  have h2071 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2071
  have _h2070 : Nonempty (sp9) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact927 : ¬(Finite (sp2)) :=
  propLogic37 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact928 : ¬(Countable (sp2)) :=
  propLogic37 _ _ fact43 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact929 : ¬(FirstCountableTopology (sp2)) :=
  propLogic37 _ _ fact44 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact930 : ¬(SecondCountableTopology (sp2)) :=
  propLogic37 _ _ fact45 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact931 : BaireSpace (sp2) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact932 : T0Space (sp2) :=
  propLogic12 _ _ fact47 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact933 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic68 _ _ _ Shared03.fact695 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact934 : ¬(T1Space (sp10)) :=
  propLogic69 _ _ _ Shared03.fact131 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact935 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic69 _ _ _ Shared03.fact111 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact936 : ¬(T2Space (sp10)) :=
  propLogic69 _ _ _ Shared03.fact133 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact937 : TopologyByExample.DSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact99 Shared03.fact686 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact938 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic68 _ _ _ Shared03.fact700 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact939 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic68 _ _ _ Shared03.fact693 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact940 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic68 _ _ _ Shared03.fact667 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact941 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic68 _ _ _ Shared03.fact691 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact942 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic68 _ _ _ Shared03.fact668 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact943 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic68 _ _ _ Shared03.fact675 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact944 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact96 Shared03.fact682 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact945 : CompactSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact87 Shared03.fact679 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact946 : LocallyCompactSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact112 Shared03.fact690 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact947 : PrespectralSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact91 Shared03.fact680 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact948 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact84 Shared03.fact677 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact949 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic69 _ _ _ Shared03.fact100 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact950 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic69 _ _ _ Shared03.fact144 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact951 : ¬(Finite (sp10)) :=
  propLogic69 _ _ _ Shared03.fact101 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact952 : ¬(Countable (sp10)) :=
  propLogic69 _ _ _ Shared03.fact98 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact953 : ¬(FirstCountableTopology (sp10)) :=
  propLogic68 _ _ _ Shared03.fact688 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact954 : ¬(SecondCountableTopology (sp10)) :=
  propLogic69 _ _ _ Shared03.fact118 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact955 : BaireSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact80 Shared03.fact674 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact956 : T0Space (sp10) :=
  propLogic67 _ _ _ Shared03.fact130 Shared03.fact696 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp51)))
private theorem fact957 : TopologyByExample.TDSpace (sp31) :=
  propLogic70 _ _ _ Shared03.fact129 Shared03.fact62 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact958 : ¬(T1Space (sp31)) :=
  propLogic55 _ _ _ Shared03.fact131 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact959 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic57 _ _ _ Shared03.fact61 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact960 : ¬(T2Space (sp31)) :=
  propLogic57 _ _ _ Shared03.fact65 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact961 : TopologyByExample.DSpace (sp31) :=
  propLogic70 _ _ _ Shared03.fact99 Shared03.fact44 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact962 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic57 _ _ _ Shared03.fact45 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact963 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic57 _ _ _ Shared03.fact46 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact964 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic57 _ _ _ Shared03.fact42 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact965 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic57 _ _ _ Shared03.fact63 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact966 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic57 _ _ _ Shared03.fact48 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact967 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic57 _ _ _ Shared03.fact47 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact968 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic70 _ _ _ Shared03.fact96 Shared03.fact55 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact969 : CompactSpace (sp31) :=
  propLogic70 _ _ _ Shared03.fact87 Shared03.fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact970 : LocallyCompactSpace (sp31) :=
  propLogic70 _ _ _ Shared03.fact112 Shared03.fact54 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact971 : PrespectralSpace (sp31) :=
  propLogic70 _ _ _ Shared03.fact91 Shared03.fact53 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact972 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic70 _ _ _ Shared03.fact84 Shared03.fact51 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact973 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic55 _ _ _ Shared03.fact100 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact974 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic57 _ _ _ Shared03.fact67 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact975 : ¬(Finite (sp31)) :=
  propLogic57 _ _ _ Shared03.fact60 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact976 : ¬(Countable (sp31)) :=
  propLogic57 _ _ _ Shared03.fact58 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact977 : ¬(FirstCountableTopology (sp31)) :=
  propLogic57 _ _ _ Shared03.fact41 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact978 : ¬(SecondCountableTopology (sp31)) :=
  propLogic57 _ _ _ Shared03.fact59 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact979 : BaireSpace (sp31) :=
  propLogic70 _ _ _ Shared03.fact80 Shared03.fact49 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact980 : T0Space (sp31) :=
  propLogic70 _ _ _ Shared03.fact130 Shared03.fact64 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact981 : TopologyByExample.TDSpace (sp28) :=
  propLogic12 _ _ Shared02.fact610 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact982 : ¬(T1Space (sp28)) :=
  have h2187 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2188 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2187
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2188
  have h2189 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2187
    let h_uncountable := h2188
    exact (inferInstance))
  let : Infinite ℝ := h2189
  have h2186 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2187
    let h_uncountable := h2188
    let h_infinite := h2189
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h2186
  have h2190 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h2190
  have _h2185 : Nonempty (sp50) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact983 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have h2195 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2196 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2195
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2196
  have h2197 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2195
    let h_uncountable := h2196
    exact (inferInstance))
  let : Infinite ℝ := h2197
  have h2194 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2195
    let h_uncountable := h2196
    let h_infinite := h2197
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h2194
  have h2198 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h2198
  have _h2193 : Nonempty (sp50) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact984 : ¬(T2Space (sp28)) :=
  have h2203 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2204 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2203
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2204
  have h2205 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2203
    let h_uncountable := h2204
    exact (inferInstance))
  let : Infinite ℝ := h2205
  have h2202 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2203
    let h_uncountable := h2204
    let h_infinite := h2205
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h2202
  have h2206 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h2206
  have _h2201 : Nonempty (sp50) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact985 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic37 _ _ Shared02.fact597 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact986 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic37 _ _ Shared02.fact617 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact987 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic37 _ _ Shared02.fact609 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact988 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic94 _ _ Shared02.fact572 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact989 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic95 _ _ _ Shared02.fact607 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact990 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic37 _ _ Shared02.fact579 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact991 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic37 _ _ Shared02.fact581 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact992 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic12 _ _ Shared02.fact591 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact993 : CompactSpace (sp28) :=
  propLogic12 _ _ Shared02.fact586 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact994 : LocallyCompactSpace (sp28) :=
  propLogic12 _ _ Shared02.fact604 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact995 : PrespectralSpace (sp28) :=
  propLogic12 _ _ Shared02.fact588 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact996 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic12 _ _ Shared02.fact584 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact997 : TopologicalSpace.NoetherianSpace (sp28) :=
  propLogic12 _ _ Shared02.fact583 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact998 : ¬(ZeroDimensionalSpace (sp28)) :=
  have h2237 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2238 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2237
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2238
  have h2239 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2237
    let h_uncountable := h2238
    exact (inferInstance))
  let : Infinite ℝ := h2239
  have h2236 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2237
    let h_uncountable := h2238
    let h_infinite := h2239
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℝ) := h2236
  have h2240 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h2240
  have _h2235 : Nonempty (sp50) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact999 : ¬(Finite (sp28)) :=
  propLogic37 _ _ Shared02.fact600 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1000 : ¬(Countable (sp28)) :=
  propLogic37 _ _ Shared02.fact595 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1001 : ¬(FirstCountableTopology (sp28)) :=
  propLogic37 _ _ Shared02.fact601 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1002 : ¬(SecondCountableTopology (sp28)) :=
  propLogic37 _ _ Shared02.fact608 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1003 : BaireSpace (sp28) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1004 : T0Space (sp28) :=
  propLogic12 _ _ Shared02.fact612 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1005 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
private theorem fact1006 : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic12 _ _ Shared03.fact50 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℝ)))
private theorem fact1007 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact503 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1008 : ¬(T1Space (sp3)) :=
  propLogic57 _ _ _ Shared01.fact506 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1009 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact496 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1010 : ¬(T2Space (sp3)) :=
  propLogic57 _ _ _ Shared01.fact508 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1011 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact484 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1012 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact509 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact502 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1014 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic57 _ _ _ Shared01.fact452 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1015 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact498 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1016 : TopologyByExample.BSpace (sp3) :=
  propLogic70 _ _ _ Shared01.fact680 Shared01.fact456 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1017 : TopologyByExample.CSpace (sp3) :=
  propLogic70 _ _ _ Shared01.fact693 Shared01.fact465 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1018 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic70 _ _ _ Shared01.fact705 Shared01.fact479 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1019 : ¬(CompactSpace (sp3)) :=
  propLogic55 _ _ _ Shared01.fact698 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1020 : LocallyCompactSpace (sp3) :=
  propLogic70 _ _ _ Shared01.fact718 Shared01.fact497 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1021 : PrespectralSpace (sp3) :=
  propLogic70 _ _ _ Shared01.fact701 Shared01.fact475 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1022 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic55 _ _ _ Shared01.fact695 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1023 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic55 _ _ _ Shared01.fact720 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1024 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic57 _ _ _ Shared01.fact516 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1025 : ¬(Finite (sp3)) :=
  propLogic57 _ _ _ Shared01.fact487 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1026 : ¬(Countable (sp3)) :=
  propLogic57 _ _ _ Shared01.fact482 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1027 : FirstCountableTopology (sp3) :=
  propLogic70 _ _ _ Shared01.fact715 Shared01.fact492 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1028 : ¬(SecondCountableTopology (sp3)) :=
  propLogic57 _ _ _ Shared01.fact500 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1029 : BaireSpace (sp3) :=
  propLogic70 _ _ _ Shared01.fact690 Shared01.fact463 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1030 : T0Space (sp3) :=
  propLogic70 _ _ _ Shared01.fact733 Shared01.fact504 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1031 : TopologyByExample.TDSpace (sp8) :=
  propLogic67 _ _ _ Shared02.fact73 Shared03.fact562 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1032 : ¬(T1Space (sp8)) :=
  propLogic68 _ _ _ Shared03.fact565 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1033 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic68 _ _ _ Shared03.fact552 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1034 : ¬(T2Space (sp8)) :=
  propLogic68 _ _ _ Shared03.fact567 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1035 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic68 _ _ _ Shared03.fact543 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1036 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic68 _ _ _ Shared03.fact568 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1037 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic68 _ _ _ Shared03.fact560 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1038 : AlexandrovDiscrete (sp8) :=
  propLogic67 _ _ _ Shared03.fact922 Shared03.fact521 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1039 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic68 _ _ _ Shared03.fact556 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1040 : TopologyByExample.BSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact923 Shared03.fact523 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1041 : TopologyByExample.CSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact924 Shared03.fact527 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1042 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact903 Shared03.fact538 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1043 : ¬(CompactSpace (sp8)) :=
  propLogic69 _ _ _ Shared03.fact897 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1044 : LocallyCompactSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact902 Shared03.fact553 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1045 : PrespectralSpace (sp8) :=
  propLogic67 _ _ _ Shared02.fact58 Shared03.fact534 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1046 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic68 _ _ _ Shared03.fact528 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1047 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic69 _ _ _ Shared03.fact918 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1048 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic68 _ _ _ Shared03.fact575 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1049 : ¬(Finite (sp8)) :=
  propLogic69 _ _ _ Shared03.fact896 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1050 : ¬(Countable (sp8)) :=
  propLogic69 _ _ _ Shared03.fact908 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1051 : FirstCountableTopology (sp8) :=
  propLogic67 _ _ _ Shared02.fact66 Shared03.fact548 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1052 : ¬(SecondCountableTopology (sp8)) :=
  propLogic69 _ _ _ Shared03.fact932 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1053 : BaireSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact893 Shared03.fact525 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1054 : T0Space (sp8) :=
  propLogic67 _ _ _ Shared03.fact938 Shared03.fact563 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1055 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic55 _ _ _ Shared03.fact280 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1056 : ¬(T1Space (sp6)) :=
  propLogic55 _ _ _ Shared03.fact300 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1057 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic55 _ _ _ Shared03.fact298 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1058 : ¬(T2Space (sp6)) :=
  propLogic55 _ _ _ Shared03.fact301 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1059 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic57 _ _ _ Shared01.fact995 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1060 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic57 _ _ _ Shared01.fact1016 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1061 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic57 _ _ _ Shared01.fact1010 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1062 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic55 _ _ _ Shared03.fact281 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1063 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic70 _ _ _ Shared03.fact299 Shared01.fact1005 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1064 : TopologyByExample.BSpace (sp22) :=
  propLogic70 _ _ _ Shared03.fact1112 Shared01.fact680 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1065 : TopologyByExample.BSpace (sp6) :=
  propLogic70 _ _ _ Shared03.fact282 fact1064 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1066 : TopologyByExample.CSpace (sp22) :=
  propLogic70 _ _ _ Shared03.fact1116 Shared01.fact693 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1067 : TopologyByExample.CSpace (sp6) :=
  propLogic70 _ _ _ Shared03.fact283 fact1066 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1068 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic70 _ _ _ Shared03.fact293 Shared01.fact992 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1069 : ¬(CompactSpace (sp6)) :=
  propLogic57 _ _ _ Shared01.fact985 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1070 : LocallyCompactSpace (sp6) :=
  propLogic70 _ _ _ Shared03.fact284 Shared01.fact1002 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1071 : PrespectralSpace (sp6) :=
  propLogic70 _ _ _ Shared03.fact292 Shared01.fact988 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1072 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic57 _ _ _ Shared01.fact984 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1073 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic57 _ _ _ Shared01.fact1003 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1074 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic55 _ _ _ Shared03.fact303 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1075 : ¬(Finite (sp6)) :=
  propLogic55 _ _ _ Shared03.fact295 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1076 : ¬(Countable (sp6)) :=
  propLogic57 _ _ _ Shared01.fact993 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1077 : FirstCountableTopology (sp6) :=
  propLogic70 _ _ _ Shared03.fact297 Shared01.fact999 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1078 : ¬(SecondCountableTopology (sp6)) :=
  propLogic57 _ _ _ Shared01.fact1006 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1079 : BaireSpace (sp6) :=
  propLogic70 _ _ _ Shared03.fact288 Shared01.fact983 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1080 : T0Space (sp6) :=
  propLogic70 _ _ _ Shared03.fact279 Shared01.fact1011 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact1081 : TopologyByExample.TDSpace (sp22) :=
  propLogic70 _ _ _ Shared00.fact200 Shared01.fact732 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1082 : AlexandrovDiscrete (sp22) :=
  propLogic70 _ _ _ Shared03.fact904 Shared01.fact677 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact1083 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic37 _ _ fact283 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact1084 : ¬(T1Space (sp13)) :=
  have h2414 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2414
  have _h2413 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1085 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have h2418 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2418
  have _h2417 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1086 : ¬(T2Space (sp13)) :=
  have h2422 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2422
  have _h2421 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1087 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic37 _ _ fact287 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1088 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic37 _ _ fact288 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1089 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic37 _ _ fact289 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1090 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic94 _ _ fact290 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1091 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic95 _ _ _ fact291 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1092 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic37 _ _ fact292 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1093 : TopologyByExample.CSpace (sp13) :=
  propLogic12 _ _ fact293 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1094 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic12 _ _ fact294 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1095 : ¬(CompactSpace (sp13)) :=
  propLogic37 _ _ fact295 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1096 : LocallyCompactSpace (sp13) :=
  propLogic12 _ _ fact296 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1097 : ¬(PrespectralSpace (sp13)) :=
  propLogic37 _ _ fact297 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1098 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic12 _ _ fact298 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1099 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic37 _ _ fact299 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1100 : ¬(ZeroDimensionalSpace (sp13)) :=
  have h2452 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2452
  have _h2451 : Nonempty (sp32) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1101 : ¬(Finite (sp13)) :=
  propLogic37 _ _ fact301 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1102 : ¬(Countable (sp13)) :=
  propLogic37 _ _ fact302 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1103 : FirstCountableTopology (sp13) :=
  propLogic12 _ _ fact303 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1104 : ¬(SecondCountableTopology (sp13)) :=
  propLogic37 _ _ fact304 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1105 : BaireSpace (sp13) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1106 : T0Space (sp13) :=
  propLogic12 _ _ fact306 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1107 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic68 _ _ _ Shared01.fact503 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1108 : ¬(T1Space (sp15)) :=
  propLogic68 _ _ _ Shared01.fact506 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1109 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic68 _ _ _ Shared01.fact496 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1110 : ¬(T2Space (sp15)) :=
  propLogic68 _ _ _ Shared01.fact508 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1111 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic68 _ _ _ Shared01.fact484 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1112 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic68 _ _ _ Shared01.fact509 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1113 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic68 _ _ _ Shared01.fact502 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1114 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic68 _ _ _ Shared01.fact452 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1115 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic68 _ _ _ Shared01.fact498 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1116 : TopologyByExample.BSpace (sp15) :=
  propLogic67 _ _ _ Shared03.fact923 Shared01.fact456 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1117 : TopologyByExample.CSpace (sp15) :=
  propLogic67 _ _ _ Shared03.fact924 Shared01.fact465 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1118 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic67 _ _ _ Shared03.fact903 Shared01.fact479 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1119 : ¬(CompactSpace (sp15)) :=
  propLogic69 _ _ _ Shared03.fact897 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1120 : LocallyCompactSpace (sp15) :=
  propLogic67 _ _ _ Shared03.fact902 Shared01.fact497 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1121 : PrespectralSpace (sp15) :=
  propLogic67 _ _ _ Shared02.fact58 Shared01.fact475 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1122 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic67 _ _ _ Shared03.fact965 Shared01.fact469 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1123 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic69 _ _ _ Shared03.fact918 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1124 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic68 _ _ _ Shared01.fact516 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1125 : ¬(Finite (sp15)) :=
  propLogic69 _ _ _ Shared03.fact896 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1126 : ¬(Countable (sp15)) :=
  propLogic69 _ _ _ Shared03.fact908 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1127 : FirstCountableTopology (sp15) :=
  propLogic67 _ _ _ Shared02.fact66 Shared01.fact492 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1128 : ¬(SecondCountableTopology (sp15)) :=
  propLogic69 _ _ _ Shared03.fact932 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1129 : BaireSpace (sp15) :=
  propLogic67 _ _ _ Shared03.fact893 Shared01.fact463 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1130 : T0Space (sp15) :=
  propLogic67 _ _ _ Shared03.fact938 Shared01.fact504 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1131 : TopologyByExample.TDSpace (sp35) :=
  propLogic70 _ _ _ Shared02.fact73 Shared03.fact561 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1132 : ¬(T1Space (sp35)) :=
  propLogic57 _ _ _ Shared03.fact564 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1133 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic57 _ _ _ Shared03.fact551 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1134 : ¬(T2Space (sp35)) :=
  propLogic57 _ _ _ Shared03.fact566 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1135 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic57 _ _ _ Shared03.fact542 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1136 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic57 _ _ _ Shared03.fact550 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1137 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic57 _ _ _ Shared03.fact559 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1138 : AlexandrovDiscrete (sp35) :=
  propLogic70 _ _ _ Shared03.fact922 Shared03.fact520 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1139 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic57 _ _ _ Shared03.fact544 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1140 : TopologyByExample.BSpace (sp35) :=
  propLogic70 _ _ _ Shared03.fact923 Shared03.fact522 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1141 : TopologyByExample.CSpace (sp35) :=
  propLogic70 _ _ _ Shared03.fact924 Shared03.fact526 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1142 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic70 _ _ _ Shared03.fact903 Shared03.fact536 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1143 : ¬(CompactSpace (sp35)) :=
  propLogic55 _ _ _ Shared03.fact897 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1144 : LocallyCompactSpace (sp35) :=
  propLogic70 _ _ _ Shared03.fact902 Shared03.fact535 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1145 : PrespectralSpace (sp35) :=
  propLogic70 _ _ _ Shared02.fact58 Shared03.fact532 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1146 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic70 _ _ _ Shared03.fact965 Shared02.fact19 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1147 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic55 _ _ _ Shared03.fact918 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1148 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic57 _ _ _ Shared03.fact574 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1149 : ¬(Finite (sp35)) :=
  propLogic57 _ _ _ Shared03.fact545 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1150 : ¬(Countable (sp35)) :=
  propLogic57 _ _ _ Shared03.fact540 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1151 : FirstCountableTopology (sp35) :=
  propLogic70 _ _ _ Shared02.fact66 Shared03.fact547 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1152 : ¬(SecondCountableTopology (sp35)) :=
  propLogic57 _ _ _ Shared03.fact557 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1153 : BaireSpace (sp35) :=
  propLogic70 _ _ _ Shared03.fact893 Shared03.fact524 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1154 : T0Space (sp35) :=
  propLogic70 _ _ _ Shared03.fact938 Shared03.fact549 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1155 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic55 _ _ _ Shared03.fact280 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1156 : ¬(T1Space (sp20)) :=
  propLogic55 _ _ _ Shared03.fact300 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1157 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic55 _ _ _ Shared03.fact298 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1158 : ¬(T2Space (sp20)) :=
  propLogic55 _ _ _ Shared03.fact301 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1159 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic57 _ _ _ Shared03.fact911 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1160 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic57 _ _ _ Shared03.fact944 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1161 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic57 _ _ _ Shared03.fact937 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1162 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic55 _ _ _ Shared03.fact281 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1163 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic70 _ _ _ Shared03.fact299 Shared03.fact930 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1164 : TopologyByExample.BSpace (sp43) :=
  propLogic70 _ _ _ Shared03.fact923 Shared03.fact1112 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1165 : TopologyByExample.BSpace (sp20) :=
  propLogic70 _ _ _ Shared03.fact282 fact1164 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1166 : TopologyByExample.CSpace (sp43) :=
  propLogic70 _ _ _ Shared03.fact924 Shared03.fact1116 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1167 : TopologyByExample.CSpace (sp20) :=
  propLogic70 _ _ _ Shared03.fact283 fact1166 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1168 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic70 _ _ _ Shared03.fact293 Shared03.fact907 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1169 : ¬(CompactSpace (sp20)) :=
  propLogic57 _ _ _ Shared03.fact898 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1170 : LocallyCompactSpace (sp20) :=
  propLogic70 _ _ _ Shared03.fact284 Shared03.fact917 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1171 : PrespectralSpace (sp43) :=
  propLogic70 _ _ _ Shared02.fact58 Shared03.fact1123 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1172 : PrespectralSpace (sp20) :=
  propLogic70 _ _ _ Shared03.fact292 fact1171 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1173 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic70 _ _ _ Shared03.fact965 Shared03.fact1119 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1174 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic70 _ _ _ Shared03.fact290 fact1173 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1175 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic57 _ _ _ Shared03.fact919 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1176 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic55 _ _ _ Shared03.fact303 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1177 : ¬(Finite (sp20)) :=
  propLogic55 _ _ _ Shared03.fact295 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1178 : ¬(Countable (sp20)) :=
  propLogic57 _ _ _ Shared03.fact909 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1179 : FirstCountableTopology (sp43) :=
  propLogic70 _ _ _ Shared02.fact66 Shared03.fact1093 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1180 : FirstCountableTopology (sp20) :=
  propLogic70 _ _ _ Shared03.fact297 fact1179 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1181 : ¬(SecondCountableTopology (sp20)) :=
  propLogic57 _ _ _ Shared03.fact933 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1182 : BaireSpace (sp20) :=
  propLogic70 _ _ _ Shared03.fact288 Shared03.fact895 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1183 : T0Space (sp20) :=
  propLogic70 _ _ _ Shared03.fact279 Shared03.fact939 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1184 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic43 _ _ _ Shared03.fact280 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1185 : ¬(T1Space (sp46)) :=
  propLogic43 _ _ _ Shared03.fact300 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1186 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic43 _ _ _ Shared03.fact298 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1187 : ¬(T2Space (sp46)) :=
  propLogic43 _ _ _ Shared03.fact301 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1188 : TopologyByExample.DSpace (sp46) :=
  propLogic65 _ _ _ Shared03.fact285 Shared03.fact927 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1189 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic65 _ _ _ Shared03.fact287 Shared02.fact74 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1190 : TopologyByExample.SoberSpace (sp46) :=
  propLogic65 _ _ _ Shared03.fact286 Shared02.fact71 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1191 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic43 _ _ _ Shared03.fact281 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1192 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic65 _ _ _ Shared03.fact299 Shared03.fact928 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1193 : TopologyByExample.BSpace (sp46) :=
  propLogic65 _ _ _ Shared03.fact282 Shared03.fact923 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1194 : TopologyByExample.CSpace (sp46) :=
  propLogic65 _ _ _ Shared03.fact283 Shared03.fact924 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1195 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic65 _ _ _ Shared03.fact293 Shared03.fact903 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1196 : ¬(CompactSpace (sp46)) :=
  propLogic46 _ _ _ Shared03.fact897 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1197 : LocallyCompactSpace (sp46) :=
  propLogic65 _ _ _ Shared03.fact284 Shared03.fact902 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1198 : PrespectralSpace (sp46) :=
  propLogic65 _ _ _ Shared03.fact292 Shared02.fact58 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1199 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic65 _ _ _ Shared03.fact290 Shared03.fact965 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1200 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic46 _ _ _ Shared03.fact918 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1201 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic43 _ _ _ Shared03.fact303 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1202 : ¬(Finite (sp46)) :=
  propLogic46 _ _ _ Shared03.fact896 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1203 : ¬(Countable (sp46)) :=
  propLogic46 _ _ _ Shared03.fact908 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1204 : FirstCountableTopology (sp46) :=
  propLogic65 _ _ _ Shared03.fact297 Shared02.fact66 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1205 : ¬(SecondCountableTopology (sp46)) :=
  propLogic46 _ _ _ Shared03.fact932 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1206 : BaireSpace (sp46) :=
  propLogic65 _ _ _ Shared03.fact288 Shared03.fact893 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1207 : T0Space (sp46) :=
  propLogic65 _ _ _ Shared03.fact279 Shared03.fact938 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1208 : TopologyByExample.TDSpace (sp43) :=
  propLogic70 _ _ _ Shared02.fact73 Shared00.fact200 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1209 : AlexandrovDiscrete (sp43) :=
  propLogic70 _ _ _ Shared03.fact922 Shared03.fact904 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1210 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have h2674 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2674
  have _h2673 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h2674
    exact (inferInstance))
  have _h2675 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact445 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1211 : ¬(T2Space (sp55)) :=
  have h2679 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2679
  have _h2678 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h2679
    exact (inferInstance))
  have _h2680 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact466 («conditional_rule.product-t2» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1212 : TopologyByExample.SoberSpace (sp55) :=
  propLogic15 _ _ _ Shared01.fact113 Shared03.fact705 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1213 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic4 _ _ fact1212 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp55)))
private theorem fact1214 : ¬(AlexandrovDiscrete (sp55)) :=
  have h2688 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2688
  have _h2687 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h2688
    exact (inferInstance))
  have _h2689 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact412 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1215 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have h2693 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2693
  have _h2692 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h2693
    exact (inferInstance))
  have _h2694 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic64 _ _ _ _ _ Shared03.fact450 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1216 : ¬(TopologyByExample.BSpace (sp55)) :=
  have h2698 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2698
  have _h2697 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h2698
    exact (inferInstance))
  have _h2699 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact415 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1217 : ¬(TopologyByExample.CSpace (sp55)) :=
  have h2703 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2703
  have _h2702 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h2703
    exact (inferInstance))
  have _h2704 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact414 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1218 : ¬(ZeroDimensionalSpace (sp55)) :=
  have h2708 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2708
  have _h2707 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h2708
    exact (inferInstance))
  have _h2709 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact410 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1219 : ¬(Finite (sp55)) :=
  have h2713 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2713
  have _h2712 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h2713
    exact (inferInstance))
  have _h2714 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact439 («conditional_rule.product-finite» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1220 : BaireSpace (sp55) :=
  have h2718 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2718
  have _h2717 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h2718
    exact (inferInstance))
  have _h2719 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ _ _ Shared01.fact99 Shared03.fact429 Shared03.fact706 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1221 : TopologyByExample.TDSpace (sp23) :=
  propLogic12 _ _ fact465 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1222 : ¬(T1Space (sp23)) :=
  have h2726 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2726
  have h2725 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2726
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2725
  have _h2724 : Nonempty (sp42) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1223 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have h2731 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2731
  have h2730 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2731
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2730
  have _h2729 : Nonempty (sp42) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1224 : ¬(T2Space (sp23)) :=
  have h2736 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2736
  have h2735 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2736
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2735
  have _h2734 : Nonempty (sp42) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1225 : TopologyByExample.DSpace (sp23) :=
  propLogic12 _ _ fact471 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1226 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic37 _ _ fact472 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1227 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic37 _ _ fact473 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1228 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic94 _ _ fact474 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1229 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic95 _ _ _ fact475 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1230 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic37 _ _ fact476 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1231 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic37 _ _ fact477 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1232 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic12 _ _ fact479 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1233 : ¬(CompactSpace (sp23)) :=
  propLogic37 _ _ fact481 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1234 : LocallyCompactSpace (sp23) :=
  propLogic12 _ _ fact483 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1235 : PrespectralSpace (sp23) :=
  propLogic12 _ _ fact485 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1236 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic37 _ _ fact487 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1237 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic37 _ _ fact489 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1238 : ¬(ZeroDimensionalSpace (sp23)) :=
  have h2767 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2767
  have h2766 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2767
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2766
  have _h2765 : Nonempty (sp42) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1239 : ¬(Finite (sp23)) :=
  propLogic37 _ _ fact491 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1240 : Countable (sp23) :=
  propLogic12 _ _ fact493 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1241 : FirstCountableTopology (sp23) :=
  propLogic12 _ _ fact495 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1242 : SecondCountableTopology (sp23) :=
  propLogic12 _ _ fact497 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1243 : BaireSpace (sp23) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1244 : T0Space (sp23) :=
  propLogic12 _ _ fact500 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1245 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact1163 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1246 : ¬(T2Space (sp58)) :=
  propLogic57 _ _ _ Shared03.fact1168 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1247 : TopologyByExample.WellFilteredSpace ℕ :=
  propLogic4 _ _ fact137 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ)))
private theorem fact1248 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic70 _ _ _ fact1247 Shared03.fact1170 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1249 : TopologyByExample.SoberSpace (sp58) :=
  propLogic70 _ _ _ Shared01.fact113 Shared03.fact1166 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1250 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic57 _ _ _ Shared03.fact1148 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1251 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact1165 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1252 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact1151 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1253 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact1150 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1254 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact1171 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1255 : ¬(Finite (sp58)) :=
  propLogic55 _ _ _ Shared01.fact100 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1256 : BaireSpace (sp58) :=
  propLogic70 _ _ _ Shared01.fact99 Shared03.fact1153 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1257 : TopologyByExample.TDSpace (sp54) :=
  propLogic70 _ _ _ Shared03.fact206 fact149 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1258 : ¬(T1Space (sp54)) :=
  propLogic55 _ _ _ Shared03.fact208 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1259 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic55 _ _ _ Shared03.fact196 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1260 : ¬(T2Space (sp54)) :=
  propLogic55 _ _ _ Shared03.fact209 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1261 : TopologyByExample.DSpace (sp54) :=
  propLogic70 _ _ _ Shared03.fact190 fact154 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1262 : TopologyByExample.WellFilteredSpace (OnePoint (ℕ)) :=
  propLogic36 _ _ _ _ _ _ _ _ _ _ Shared01.fact107 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1263 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic70 _ _ _ Shared03.fact210 fact1262 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1264 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic34 _ _ _ _ _ _ _ _ _ _ Shared01.fact107 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1265 : TopologyByExample.SoberSpace (sp54) :=
  propLogic70 _ _ _ Shared03.fact203 fact1264 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1266 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic94 _ _ Shared01.fact101 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1267 : ¬(AlexandrovDiscrete (OnePoint (ℕ))) :=
  propLogic17 _ _ _ fact148 fact1266 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1268 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic57 _ _ _ fact1267 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1269 : ¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ))) :=
  propLogic10 _ _ _ fact149 fact1267 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1270 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic57 _ _ _ fact1269 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1271 : ¬(TopologyByExample.CSpace (OnePoint (ℕ))) :=
  propLogic10 _ _ _ fact149 fact1267 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1272 : ¬(TopologyByExample.BSpace (OnePoint (ℕ))) :=
  propLogic0 _ _ fact1271 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint (ℕ))))
private theorem fact1273 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic57 _ _ _ fact1272 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1274 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic57 _ _ _ fact1271 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1275 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic70 _ _ _ Shared03.fact188 fact167 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1276 : ¬(CompactSpace (sp54)) :=
  propLogic55 _ _ _ Shared03.fact184 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1277 : LocallyCompactSpace (sp54) :=
  propLogic70 _ _ _ Shared03.fact187 fact166 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1278 : PrespectralSpace (sp54) :=
  propLogic70 _ _ _ Shared03.fact185 fact172 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1279 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic70 _ _ _ Shared03.fact181 fact174 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1280 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic55 _ _ _ Shared03.fact197 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1281 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic55 _ _ _ Shared03.fact195 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1282 : ¬(Finite (sp54)) :=
  propLogic55 _ _ _ Shared03.fact191 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1283 : Countable (sp54) :=
  propLogic70 _ _ _ Shared03.fact189 fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1284 : FirstCountableTopology (sp54) :=
  propLogic70 _ _ _ Shared03.fact192 fact549 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1285 : SecondCountableTopology (sp54) :=
  propLogic70 _ _ _ Shared03.fact202 fact552 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1286 : BaireSpace (OnePoint (ℕ)) :=
  propLogic28 _ _ Shared01.fact99 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1287 : BaireSpace (sp54) :=
  propLogic70 _ _ _ Shared03.fact178 fact1286 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1288 : T0Space (sp54) :=
  propLogic70 _ _ _ Shared03.fact205 fact185 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1289 : TopologyByExample.TDSpace (sp56) :=
  propLogic12 _ _ fact149 («conditional_rule.open-extension-t-d» (X := (OnePoint (ℕ))))
private theorem fact1290 : PreconnectedSpace (sp56) :=
  propLogic30 _ («conditional_rule.open-extension-connected» (X := (OnePoint (ℕ))))
private theorem fact1291 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic32 _ _ Shared01.fact112 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact1292 : TopologyByExample.ScatteredSpace (sp56) :=
  propLogic12 _ _ fact1291 («conditional_rule.open-extension-scattered» (X := (OnePoint (ℕ))))
private theorem fact1293 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic24 _ _ _ fact1291 fact148 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact1294 : TopologyByExample.HasDispersionPoint (sp56) :=
  propLogic104 _ _ fact1293 («conditional_rule.open-extension-dispersion-point» (X := (OnePoint (ℕ))))
private theorem fact1295 : TopologyByExample.HasIsolatedPoint (sp56) :=
  propLogic105 _ _ _ fact1292 fact1294 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (sp56)) (h2 := h2))
private theorem fact1296 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic79 _ _ Shared01.fact100 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact1297 : ¬(Finite (sp56)) :=
  propLogic37 _ _ fact1296 («conditional_rule.open-extension-finite» (X := (OnePoint (ℕ))))
private theorem fact1298 : ¬(Subsingleton (sp56)) :=
  propLogic1 _ _ fact1297 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp56)))
private theorem fact1299 : ¬(T1Space (sp56)) :=
  propLogic44 _ _ _ _ fact1290 fact1295 fact1298 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp56)))
private theorem fact1300 : PrespectralSpace (sp56) :=
  propLogic12 _ _ fact172 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact1301 : T2Space (OnePoint (ℕ)) :=
  propLogic106 _ _ _ Shared01.fact107 fact162 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact1302 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (ℕ))) :=
  propLogic83 _ _ _ fact1291 fact1266 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1303 : ¬(LocallyPathConnectedSpace (OnePoint (ℕ))) :=
  propLogic10 _ _ _ fact1301 fact1302 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (OnePoint (ℕ))))
private theorem fact1304 : ¬(LocallyPathConnectedSpace (sp56)) :=
  propLogic37 _ _ fact1303 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint (ℕ))))
private theorem fact1305 : ¬(IndiscreteTopology (sp56)) :=
  propLogic0 _ _ fact1304 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp56)))
private theorem fact1306 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic25 _ _ _ fact1290 fact1305 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp56)))
private theorem fact1307 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic66 _ _ _ fact1300 fact1306 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp56)))
private theorem fact1308 : CompactSpace (sp56) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (OnePoint (ℕ))))
private theorem fact1309 : Countable (sp56) :=
  propLogic12 _ _ fact180 («conditional_rule.open-extension-countable» (X := (OnePoint (ℕ))))
private theorem fact1310 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic83 _ _ _ fact1293 fact1266 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1311 : ¬(LocallyConnectedSpace (sp56)) :=
  propLogic37 _ _ fact1310 («conditional_rule.open-extension-locally-connected» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1312 : ¬(∃ o : LinearOrder (sp56), @OrderTopology (sp56) _ o.toPreorder) := by
  have h2917 : (∃ o : LinearOrder (sp56), @OrderTopology (sp56) _ o.toPreorder) → (PreconnectedSpace (sp56)) → (LocallyConnectedSpace (sp56)) := by
    clear * - 
    let X : Type _ := sp56
    intro h1 h2
    let : PreconnectedSpace (sp56) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp56))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp56))
  have h2912 : ¬(∃ o : LinearOrder (sp56), @OrderTopology (sp56) _ o.toPreorder) := propLogic66 (PreconnectedSpace (sp56)) (∃ o : LinearOrder (sp56), @OrderTopology (sp56) _ o.toPreorder) (LocallyConnectedSpace (sp56)) fact1290 fact1311 h2917
  exact h2912
private theorem fact1313 : ¬(T2Space (sp56)) :=
  propLogic44 _ _ _ _ fact1308 fact1309 fact1312 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (sp56)))
private theorem fact1314 : TopologyByExample.DSpace (sp56) :=
  propLogic12 _ _ fact154 («conditional_rule.open-extension-d-space» (X := (OnePoint (ℕ))))
private theorem fact1315 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic12 _ _ fact1262 («conditional_rule.open-extension-well-filtered» (X := (OnePoint (ℕ))))
private theorem fact1316 : TopologyByExample.SoberSpace (sp56) :=
  propLogic12 _ _ fact1264 («conditional_rule.open-extension-sober» (X := (OnePoint (ℕ))))
private theorem fact1317 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic37 _ _ fact1267 («conditional_rule.open-extension-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1318 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic37 _ _ fact1269 («conditional_rule.open-extension-scott» (X := (OnePoint (ℕ))))
private theorem fact1319 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic37 _ _ fact1272 («conditional_rule.open-extension-b-space» (X := (OnePoint (ℕ))))
private theorem fact1320 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic37 _ _ fact1271 («conditional_rule.open-extension-c-space» (X := (OnePoint (ℕ))))
private theorem fact1321 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic12 _ _ fact167 («conditional_rule.open-extension-core-compact» (X := (OnePoint (ℕ))))
private theorem fact1322 : LocallyCompactSpace (sp56) :=
  propLogic12 _ _ fact166 («conditional_rule.open-extension-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact1323 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic12 _ _ fact174 («conditional_rule.open-extension-coherent» (X := (OnePoint (ℕ))))
private theorem fact1324 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic37 _ _ fact176 («conditional_rule.open-extension-noetherian» (X := (OnePoint (ℕ))))
private theorem fact1325 : FirstCountableTopology (sp56) :=
  propLogic12 _ _ fact549 («conditional_rule.open-extension-first-countable» (X := (OnePoint (ℕ))))
private theorem fact1326 : SecondCountableTopology (sp56) :=
  propLogic12 _ _ fact552 («conditional_rule.open-extension-second-countable» (X := (OnePoint (ℕ))))
private theorem fact1327 : BaireSpace (sp56) :=
  propLogic12 _ _ fact1286 («conditional_rule.open-extension-baire» (X := (OnePoint (ℕ))))
private theorem fact1328 : T0Space (sp56) :=
  propLogic12 _ _ fact185 («conditional_rule.open-extension-t0» (X := (OnePoint (ℕ))))
private theorem fact1329 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic37 _ _ Shared02.fact560 («conditional_rule.closed-extension-t-d» (X := (sp49)))
private theorem fact1330 : ¬(T1Space (sp26)) :=
  have h2954 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2954
  have h2953 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2954
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2953
  have h2955 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2955
  have _h2952 : Nonempty (sp49) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1331 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have h2960 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2960
  have h2959 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2960
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2959
  have h2961 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2961
  have _h2958 : Nonempty (sp49) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1332 : ¬(T2Space (sp26)) :=
  have h2966 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2966
  have h2965 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2966
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2965
  have h2967 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2967
  have _h2964 : Nonempty (sp49) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1333 : TopologyByExample.DSpace (sp26) :=
  propLogic12 _ _ Shared02.fact551 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1334 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic37 _ _ Shared02.fact566 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1335 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic37 _ _ Shared02.fact559 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1336 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic94 _ _ Shared02.fact540 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1337 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic95 _ _ _ Shared02.fact557 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1338 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic37 _ _ Shared02.fact541 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1339 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic37 _ _ Shared02.fact543 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1340 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic12 _ _ Shared02.fact549 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1341 : CompactSpace (sp26) :=
  propLogic12 _ _ Shared02.fact547 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1342 : LocallyCompactSpace (sp26) :=
  propLogic12 _ _ Shared02.fact556 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1343 : PrespectralSpace (sp26) :=
  propLogic12 _ _ Shared02.fact548 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1344 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic12 _ _ Shared02.fact545 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1345 : TopologicalSpace.NoetherianSpace (sp26) :=
  propLogic12 _ _ Shared02.fact544 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1346 : ¬(ZeroDimensionalSpace (sp26)) :=
  have h2998 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2998
  have h2997 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2998
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2997
  have h2999 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2999
  have _h2996 : Nonempty (sp49) := inferInstance
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1347 : ¬(Finite (sp26)) :=
  propLogic37 _ _ Shared02.fact552 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1348 : Countable (sp26) :=
  propLogic12 _ _ Shared02.fact550 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1349 : FirstCountableTopology (sp26) :=
  propLogic12 _ _ Shared02.fact553 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1350 : SecondCountableTopology (sp26) :=
  propLogic12 _ _ Shared02.fact558 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1351 : BaireSpace (sp26) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1352 : T0Space (sp26) :=
  propLogic12 _ _ Shared02.fact561 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1353 : TopologyByExample.TDSpace (sp52) :=
  propLogic12 _ _ Shared03.fact651 («conditional_rule.closed-extension-t-d» (X := (CofiniteTopology ℕ)))
private theorem fact1354 : ¬(T1Space (sp52)) :=
  have h3017 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3017
  have _h3016 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3017
    exact (inferInstance))
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (CofiniteTopology ℕ)))
private theorem fact1355 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have h3021 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3021
  have _h3020 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3021
    exact (inferInstance))
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
private theorem fact1356 : ¬(T2Space (sp52)) :=
  have h3025 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3025
  have _h3024 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3025
    exact (inferInstance))
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (CofiniteTopology ℕ)))
private theorem fact1357 : TopologyByExample.DSpace (sp52) :=
  propLogic12 _ _ Shared03.fact617 («conditional_rule.closed-extension-d-space» (X := (CofiniteTopology ℕ)))
private theorem fact1358 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic37 _ _ Shared03.fact618 («conditional_rule.closed-extension-well-filtered» (X := (CofiniteTopology ℕ)))
private theorem fact1359 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic37 _ _ Shared03.fact619 («conditional_rule.closed-extension-sober» (X := (CofiniteTopology ℕ)))
private theorem fact1360 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic94 _ _ Shared03.fact614 («conditional_rule.closed-extension-alexandrov-reflection» (X := (CofiniteTopology ℕ)))
private theorem fact1361 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic95 _ _ _ Shared03.fact652 («conditional_rule.closed-extension-scott» (X := (CofiniteTopology ℕ)))
private theorem fact1362 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic37 _ _ Shared03.fact621 («conditional_rule.closed-extension-b-space» (X := (CofiniteTopology ℕ)))
private theorem fact1363 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic37 _ _ Shared03.fact620 («conditional_rule.closed-extension-c-space» (X := (CofiniteTopology ℕ)))
private theorem fact1364 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic12 _ _ Shared03.fact636 («conditional_rule.closed-extension-core-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1365 : CompactSpace (sp52) :=
  propLogic12 _ _ Shared03.fact630 («conditional_rule.closed-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1366 : LocallyCompactSpace (sp52) :=
  propLogic12 _ _ Shared03.fact635 («conditional_rule.closed-extension-locally-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1367 : PrespectralSpace (sp52) :=
  propLogic12 _ _ Shared03.fact633 («conditional_rule.closed-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
private theorem fact1368 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic12 _ _ Shared02.fact217 («conditional_rule.closed-extension-coherent» (X := (CofiniteTopology ℕ)))
private theorem fact1369 : TopologicalSpace.NoetherianSpace (sp52) :=
  propLogic12 _ _ Shared03.fact632 («conditional_rule.closed-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact1370 : ¬(ZeroDimensionalSpace (sp52)) :=
  have h3055 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3055
  have _h3054 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3055
    exact (inferInstance))
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
private theorem fact1371 : ¬(Finite (sp52)) :=
  propLogic37 _ _ Shared03.fact642 («conditional_rule.closed-extension-finite» (X := (CofiniteTopology ℕ)))
private theorem fact1372 : Countable (sp52) :=
  propLogic12 _ _ Shared03.fact623 («conditional_rule.closed-extension-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1373 : FirstCountableTopology (sp52) :=
  propLogic12 _ _ Shared03.fact645 («conditional_rule.closed-extension-first-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1374 : SecondCountableTopology (sp52) :=
  propLogic12 _ _ Shared03.fact644 («conditional_rule.closed-extension-second-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1375 : BaireSpace (sp52) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (CofiniteTopology ℕ)))
private theorem fact1376 : T0Space (sp52) :=
  propLogic12 _ _ Shared03.fact657 («conditional_rule.closed-extension-t0» (X := (CofiniteTopology ℕ)))
private theorem fact1377 : TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ Shared01.fact115 fact149 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1378 : T1Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ Shared01.fact108 fact148 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1379 : TopologyByExample.KCSpace (OnePoint (ℕ)) :=
  propLogic77 _ _ _ _ _ _ _ _ _ _ Shared01.fact107 Shared01.fact111 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1380 : TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ fact137 fact1379 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1381 : T2Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ Shared01.fact107 fact1301 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1382 : TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ Shared01.fact109 fact154 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1383 : TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ fact1247 fact1262 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1384 : TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ Shared01.fact113 fact1264 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1385 : ¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic57 _ _ _ fact1267 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1386 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic57 _ _ _ fact1269 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1387 : ¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic57 _ _ _ fact1272 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1388 : ¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic57 _ _ _ fact1271 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1389 : TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ Shared01.fact105 fact167 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1390 : ¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic55 _ _ _ Shared01.fact101 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1391 : LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ Shared01.fact103 fact166 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1392 : PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ Shared01.fact104 fact172 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1393 : TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ fact138 fact174 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1394 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic55 _ _ _ fact112 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1395 : ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ Shared01.fact96 fact171 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1396 : ¬(Finite ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic55 _ _ _ Shared01.fact100 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1397 : Countable ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ fact116 fact180 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1398 : FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ Shared01.fact111 fact549 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1399 : SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ Shared01.fact110 fact552 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1400 : BaireSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ Shared01.fact99 fact1286 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1401 : T0Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic70 _ _ _ Shared01.fact114 fact185 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1402 : TopologyByExample.BSpace ℕ :=
  propLogic4 _ _ Shared01.fact97 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (ℕ)))
private theorem fact1403 : TopologyByExample.CSpace ℕ :=
  propLogic4 _ _ fact1402 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ)))
private theorem fact1404 : TopologyByExample.ScottTopologySpace ℕ :=
  propLogic24 _ _ _ fact1403 Shared01.fact109 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (ℕ)))
-- 10000000000111000000000: sum(telophase, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (14337 : Nat).testBit i.val) :=
  Core.mk_realises 14337 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact11) (dec_true fact12) (dec_true fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact23, realises36⟩
-- 10000000000111110000000: sum(either-or, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (63489 : Nat).testBit i.val) :=
  Core.mk_realises 63489 (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_true fact35) (dec_true fact36) (dec_true fact37) (dec_true fact38) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63489 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact47, realises115⟩
-- 10000000000111111000000: product(cofinite-reals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact610, Shared02.fact614, Shared02.fact603, Shared02.fact616, Shared02.fact597, Shared02.fact617, Shared02.fact609, Shared02.fact572, Shared02.fact607, Shared02.fact579, Shared02.fact581, Shared02.fact591, Shared02.fact586, Shared02.fact604, Shared02.fact588, Shared02.fact584, Shared02.fact583, Shared02.fact620, Shared02.fact600, Shared02.fact595, Shared02.fact601, Shared02.fact608, Shared02.fact580⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (129025 : Nat).testBit i.val) :=
  Core.mk_realises 129025 (dec_true Shared02.fact610) (dec_false Shared02.fact614) (dec_false Shared02.fact603) (dec_false Shared02.fact616) (dec_false Shared02.fact597) (dec_false Shared02.fact617) (dec_false Shared02.fact609) (dec_false Shared02.fact572) (dec_false Shared02.fact607) (dec_false Shared02.fact579) (dec_false Shared02.fact581) (dec_true Shared02.fact591) (dec_true Shared02.fact586) (dec_true Shared02.fact604) (dec_true Shared02.fact588) (dec_true Shared02.fact584) (dec_true Shared02.fact583) (dec_false Shared02.fact620) (dec_false Shared02.fact600) (dec_false Shared02.fact595) (dec_false Shared02.fact601) (dec_false Shared02.fact608) (dec_false Shared02.fact580)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129025 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact612, realises123⟩
-- 10001000000111111000000: open-extension(product(cofinite-naturals, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) := ⟨fact49, fact50, fact51, fact52, fact54, fact56, fact58, fact60, fact62, fact64, fact66, fact68, fact69, fact71, fact73, fact76, fact77, fact78, fact80, fact82, fact84, fact86, fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) = (fun i ↦ (129041 : Nat).testBit i.val) :=
  Core.mk_realises 129041 (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_true fact54) (dec_false fact56) (dec_false fact58) (dec_false fact60) (dec_false fact62) (dec_false fact64) (dec_false fact66) (dec_true fact68) (dec_true fact69) (dec_true fact71) (dec_true fact73) (dec_true fact76) (dec_true fact77) (dec_false fact78) (dec_false fact80) (dec_false fact82) (dec_false fact84) (dec_false fact86) (dec_false fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129041 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))), inferInstance, fact90, realises125⟩
-- 11001000000111111000000: product(cofinite-naturals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (T1Space ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) := ⟨fact48, fact91, fact92, fact93, fact53, fact55, fact57, fact59, fact61, fact63, fact65, fact67, fact94, fact70, fact72, fact75, fact74, fact95, fact79, fact81, fact83, fact85, fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)) = (fun i ↦ (129043 : Nat).testBit i.val) :=
  Core.mk_realises 129043 (dec_true fact48) (dec_true fact91) (dec_false fact92) (dec_false fact93) (dec_true fact53) (dec_false fact55) (dec_false fact57) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_false fact65) (dec_true fact67) (dec_true fact94) (dec_true fact70) (dec_true fact72) (dec_true fact75) (dec_true fact74) (dec_false fact95) (dec_false fact79) (dec_false fact81) (dec_false fact83) (dec_false fact85) (dec_false fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (CofiniteTopology ℝ)), inferInstance, fact89, realises126⟩
-- 11001000000101100001000: sum(discrete-naturals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (TopologyByExample.TDSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact113, fact114, fact115, fact117, fact118, fact119, fact120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (550931 : Nat).testBit i.val) :=
  Core.mk_realises 550931 (dec_true fact96) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_true fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_false fact108) (dec_true fact109) (dec_true fact110) (dec_false fact111) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_true fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550931 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact121, realises160⟩
-- 11001000000101110001000: sum(discrete-naturals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (TopologyByExample.TDSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (583699 : Nat).testBit i.val) :=
  Core.mk_realises 583699 (dec_true fact122) (dec_true fact123) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_true fact133) (dec_false fact134) (dec_true fact135) (dec_true fact136) (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583699 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact147, realises199⟩
-- 11001000000111110001000: sum(almost-disjoint-noetherian-nat, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness204 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) := ⟨fact150, fact151, fact152, fact153, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact168, fact169, fact170, fact173, fact175, fact177, fact178, fact179, fact181, fact182, fact183, fact184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises204 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))) = (fun i ↦ (587795 : Nat).testBit i.val) :=
  Core.mk_realises 587795 (dec_true fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_true fact168) (dec_true fact169) (dec_true fact170) (dec_true fact173) (dec_true fact175) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587795 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))), inferInstance, fact186, realises204⟩
-- 00000000011101100000100: sum(nat-top-scott, sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness249 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact187, fact188, fact189, fact190, fact192, fact194, fact196, fact197, fact199, fact201, fact203, fact205, fact207, fact209, fact211, fact213, fact215, fact216, fact217, fact219, fact221, fact223, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises249 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1076736 : Nat).testBit i.val) :=
  Core.mk_realises 1076736 (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact192) (dec_false fact194) (dec_false fact196) (dec_false fact197) (dec_false fact199) (dec_true fact201) (dec_true fact203) (dec_true fact205) (dec_false fact207) (dec_true fact209) (dec_true fact211) (dec_false fact213) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact219) (dec_true fact221) (dec_false fact223) (dec_false fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow249 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact227, realises249⟩
-- 10000001011101100000100: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness250 : (TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact228, fact229, fact230, fact231, fact191, fact193, fact195, fact232, fact198, fact200, fact202, fact204, fact206, fact208, fact210, fact212, fact214, fact233, fact234, fact218, fact220, fact222, fact224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises250 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1076865 : Nat).testBit i.val) :=
  Core.mk_realises 1076865 (dec_true fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact191) (dec_false fact193) (dec_false fact195) (dec_true fact232) (dec_false fact198) (dec_true fact200) (dec_true fact202) (dec_true fact204) (dec_false fact206) (dec_true fact208) (dec_true fact210) (dec_false fact212) (dec_false fact214) (dec_false fact233) (dec_false fact234) (dec_false fact218) (dec_true fact220) (dec_false fact222) (dec_false fact224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow250 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076865 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact226, realises250⟩
-- 00000000011111100000100: sum(product(poset-two-zeros, nat-top-scott), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness259 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises259 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1080832 : Nat).testBit i.val) :=
  Core.mk_realises 1080832 (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_true fact245) (dec_true fact246) (dec_true fact247) (dec_true fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow259 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1080832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact258, realises259⟩
-- 10000001011111100000100: sum(poset-two-zeros, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness260 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises260 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1080961 : Nat).testBit i.val) :=
  Core.mk_realises 1080961 (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_true fact268) (dec_true fact269) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_true fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow260 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1080961 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact282, realises260⟩
-- 00000000001101010000100: sum(real-scott, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness285 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises285 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (1092608 : Nat).testBit i.val) :=
  Core.mk_realises 1092608 (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_true fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_true fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow285 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092608 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact306, realises285⟩
-- 00000000001111010000100: open-extension(sum(real-scott, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness293 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) := ⟨fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises293 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (1096704 : Nat).testBit i.val) :=
  Core.mk_realises 1096704 (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_true fact318) (dec_true fact319) (dec_true fact320) (dec_false fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow293 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact330, realises293⟩
-- 00000000011101110000100: sum(nat-top-scott, sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness301 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact331, fact332, fact333, fact334, fact336, fact338, fact340, fact341, fact343, fact345, fact347, fact349, fact351, fact353, fact355, fact357, fact359, fact360, fact361, fact363, fact365, fact367, fact369⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises301 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  Core.mk_realises 1109504 (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact336) (dec_false fact338) (dec_false fact340) (dec_false fact341) (dec_false fact343) (dec_true fact345) (dec_true fact347) (dec_true fact349) (dec_false fact351) (dec_true fact353) (dec_true fact355) (dec_true fact357) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact363) (dec_true fact365) (dec_false fact367) (dec_false fact369)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow301 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact371, realises301⟩
-- 10000001011101110000100: sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness302 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact372, fact373, fact374, fact375, fact335, fact337, fact339, fact376, fact342, fact344, fact346, fact348, fact350, fact352, fact354, fact356, fact358, fact377, fact378, fact362, fact364, fact366, fact368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises302 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  Core.mk_realises 1109633 (dec_true fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact335) (dec_false fact337) (dec_false fact339) (dec_true fact376) (dec_false fact342) (dec_true fact344) (dec_true fact346) (dec_true fact348) (dec_false fact350) (dec_true fact352) (dec_true fact354) (dec_true fact356) (dec_false fact358) (dec_false fact377) (dec_false fact378) (dec_false fact362) (dec_true fact364) (dec_false fact366) (dec_false fact368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow302 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact370, realises302⟩
-- 00000000111101110000100: sum(nat-top-scott, sum(discrete-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness303 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact379, fact380, fact381, fact382, fact384, fact386, fact388, fact389, fact391, fact393, fact395, fact397, fact399, fact401, fact403, fact405, fact407, fact408, fact409, fact411, fact413, fact415, fact417⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises303 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  Core.mk_realises 1109760 (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact384) (dec_false fact386) (dec_false fact388) (dec_false fact389) (dec_true fact391) (dec_true fact393) (dec_true fact395) (dec_true fact397) (dec_false fact399) (dec_true fact401) (dec_true fact403) (dec_true fact405) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact411) (dec_true fact413) (dec_false fact415) (dec_false fact417)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow303 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact419, realises303⟩
-- 10000001111101110000100: sum(discrete-reals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness304 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact420, fact421, fact422, fact423, fact383, fact385, fact387, fact424, fact390, fact392, fact394, fact396, fact398, fact400, fact402, fact404, fact406, fact425, fact426, fact410, fact412, fact414, fact416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises304 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  Core.mk_realises 1109889 (dec_true fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact383) (dec_false fact385) (dec_false fact387) (dec_true fact424) (dec_true fact390) (dec_true fact392) (dec_true fact394) (dec_true fact396) (dec_false fact398) (dec_true fact400) (dec_true fact402) (dec_true fact404) (dec_false fact406) (dec_false fact425) (dec_false fact426) (dec_false fact410) (dec_true fact412) (dec_false fact414) (dec_false fact416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow304 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact418, realises304⟩
-- 11001000000101100000110: sum(cofinite-naturals, product(discrete-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness359 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact428, fact430, fact431, fact432, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact442, fact444, fact446, fact448, fact450, fact452, fact453, fact454, fact456, fact458, fact460, fact461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises359 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  Core.mk_realises 3172371 (dec_true fact428) (dec_true fact430) (dec_false fact431) (dec_false fact432) (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_true fact442) (dec_false fact444) (dec_true fact446) (dec_true fact448) (dec_false fact450) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact456) (dec_true fact458) (dec_true fact460) (dec_false fact461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow359 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact463, realises359⟩
-- 11001000000101100001110: sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness438 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact465, fact467, fact468, fact469, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact479, fact481, fact483, fact485, fact487, fact489, fact490, fact491, fact493, fact495, fact497, fact498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises438 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  Core.mk_realises 3696659 (dec_true fact465) (dec_true fact467) (dec_false fact468) (dec_false fact469) (dec_true fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_true fact479) (dec_false fact481) (dec_true fact483) (dec_true fact485) (dec_false fact487) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_true fact493) (dec_true fact495) (dec_true fact497) (dec_false fact498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow438 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact500, realises438⟩
-- 11001000000101110001110: sum(cofinite-naturals, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness472 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) := ⟨fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises472 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (ℕ)) = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  Core.mk_realises 3729427 (dec_true fact501) (dec_true fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_true fact512) (dec_false fact513) (dec_true fact514) (dec_true fact515) (dec_true fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_true fact520) (dec_true fact521) (dec_true fact522) (dec_false fact523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow472 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (ℕ)), inferInstance, fact524, realises472⟩
-- 11001000000111110001110: sum(cofinite-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness482 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) := ⟨fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact550, fact553, fact554⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises482 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  Core.mk_realises 3733523 (dec_true fact525) (dec_true fact526) (dec_false fact527) (dec_false fact528) (dec_true fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_true fact536) (dec_true fact537) (dec_true fact538) (dec_true fact539) (dec_true fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_true fact544) (dec_true fact550) (dec_true fact553) (dec_false fact554)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow482 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact555, realises482⟩
-- 00001000000111111001110: product(cofinite-naturals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness490 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared02.fact560, Shared02.fact563, Shared02.fact555, Shared02.fact565, Shared02.fact551, Shared02.fact566, Shared02.fact559, Shared02.fact540, Shared02.fact557, Shared02.fact541, Shared02.fact543, Shared02.fact549, Shared02.fact547, Shared02.fact556, Shared02.fact548, Shared02.fact545, Shared02.fact544, Shared02.fact569, Shared02.fact552, Shared02.fact550, Shared02.fact553, Shared02.fact558, Shared02.fact542⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises490 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  Core.mk_realises 3799056 (dec_false Shared02.fact560) (dec_false Shared02.fact563) (dec_false Shared02.fact555) (dec_false Shared02.fact565) (dec_true Shared02.fact551) (dec_false Shared02.fact566) (dec_false Shared02.fact559) (dec_false Shared02.fact540) (dec_false Shared02.fact557) (dec_false Shared02.fact541) (dec_false Shared02.fact543) (dec_true Shared02.fact549) (dec_true Shared02.fact547) (dec_true Shared02.fact556) (dec_true Shared02.fact548) (dec_true Shared02.fact545) (dec_true Shared02.fact544) (dec_false Shared02.fact569) (dec_false Shared02.fact552) (dec_true Shared02.fact550) (dec_true Shared02.fact553) (dec_true Shared02.fact558) (dec_false Shared02.fact542)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow490 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared02.fact561, realises490⟩
-- 10001000000111111001110: open-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness491 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := ⟨Shared02.fact240, Shared02.fact243, Shared02.fact233, Shared02.fact244, Shared02.fact225, Shared02.fact245, Shared02.fact239, Shared02.fact202, Shared02.fact237, Shared02.fact209, Shared02.fact215, Shared02.fact223, fact556, Shared02.fact234, Shared02.fact220, Shared02.fact218, fact557, Shared02.fact246, Shared02.fact229, Shared02.fact224, Shared02.fact232, Shared02.fact238, Shared02.fact214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises491 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  Core.mk_realises 3799057 (dec_true Shared02.fact240) (dec_false Shared02.fact243) (dec_false Shared02.fact233) (dec_false Shared02.fact244) (dec_true Shared02.fact225) (dec_false Shared02.fact245) (dec_false Shared02.fact239) (dec_false Shared02.fact202) (dec_false Shared02.fact237) (dec_false Shared02.fact209) (dec_false Shared02.fact215) (dec_true Shared02.fact223) (dec_true fact556) (dec_true Shared02.fact234) (dec_true Shared02.fact220) (dec_true Shared02.fact218) (dec_true fact557) (dec_false Shared02.fact246) (dec_false Shared02.fact229) (dec_true Shared02.fact224) (dec_true Shared02.fact232) (dec_true Shared02.fact238) (dec_false Shared02.fact214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow491 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℕ)), inferInstance, Shared02.fact242, realises491⟩
-- 11001000000111111001110: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness492 : (TopologyByExample.TDSpace (CofiniteTopology ℕ)) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℕ))) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ)) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (LocallyCompactSpace (CofiniteTopology ℕ)) ∧ (PrespectralSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℕ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) ∧ (Countable (CofiniteTopology ℕ)) ∧ (FirstCountableTopology (CofiniteTopology ℕ)) ∧ (SecondCountableTopology (CofiniteTopology ℕ)) ∧ (¬(BaireSpace (CofiniteTopology ℕ))) := ⟨Shared03.fact651, Shared03.fact616, Shared03.fact647, Shared03.fact661, Shared03.fact617, Shared03.fact618, Shared03.fact619, Shared03.fact614, Shared03.fact652, Shared03.fact621, Shared03.fact620, Shared03.fact636, Shared03.fact630, Shared03.fact635, Shared03.fact633, Shared02.fact217, Shared03.fact632, Shared03.fact665, Shared03.fact642, Shared03.fact623, Shared03.fact645, Shared03.fact644, Shared03.fact626⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises492 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  Core.mk_realises 3799059 (dec_true Shared03.fact651) (dec_true Shared03.fact616) (dec_false Shared03.fact647) (dec_false Shared03.fact661) (dec_true Shared03.fact617) (dec_false Shared03.fact618) (dec_false Shared03.fact619) (dec_false Shared03.fact614) (dec_false Shared03.fact652) (dec_false Shared03.fact621) (dec_false Shared03.fact620) (dec_true Shared03.fact636) (dec_true Shared03.fact630) (dec_true Shared03.fact635) (dec_true Shared03.fact633) (dec_true Shared02.fact217) (dec_true Shared03.fact632) (dec_false Shared03.fact665) (dec_false Shared03.fact642) (dec_true Shared03.fact623) (dec_true Shared03.fact645) (dec_true Shared03.fact644) (dec_false Shared03.fact626)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow492 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, Shared03.fact657, realises492⟩
-- 00001100000000000000001: sum(cocountable-reals, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness504 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) := ⟨fact558, fact559, fact560, fact563, fact566, fact570, fact571, fact575, fact578, fact581, fact582, fact585, fact588, fact591, fact593, fact594, fact596, fact599, fact600, fact603, fact607, fact609, fact611⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises504 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  Core.mk_realises 4194352 (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact563) (dec_true fact566) (dec_true fact570) (dec_false fact571) (dec_false fact575) (dec_false fact578) (dec_false fact581) (dec_false fact582) (dec_false fact585) (dec_false fact588) (dec_false fact591) (dec_false fact593) (dec_false fact594) (dec_false fact596) (dec_false fact599) (dec_false fact600) (dec_false fact603) (dec_false fact607) (dec_false fact609) (dec_true fact611)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow504 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact612, realises504⟩
-- 10001100000000000000001: closed-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness505 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact614, fact615, fact616, fact617, fact619, fact621, fact623, fact625, fact627, fact629, fact631, fact633, fact635, fact637, fact639, fact641, fact643, fact644, fact646, fact648, fact650, fact652, fact653⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises505 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  Core.mk_realises 4194353 (dec_true fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_true fact619) (dec_true fact621) (dec_false fact623) (dec_false fact625) (dec_false fact627) (dec_false fact629) (dec_false fact631) (dec_false fact633) (dec_false fact635) (dec_false fact637) (dec_false fact639) (dec_false fact641) (dec_false fact643) (dec_false fact644) (dec_false fact646) (dec_false fact648) (dec_false fact650) (dec_false fact652) (dec_true fact653)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow505 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact655, realises505⟩
-- 11001100000000000000001: sum(telophase, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness506 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact613, fact656, fact657, fact658, fact618, fact620, fact622, fact624, fact626, fact628, fact630, fact632, fact634, fact636, fact638, fact640, fact642, fact659, fact645, fact647, fact649, fact651, fact660⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises506 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  Core.mk_realises 4194355 (dec_true fact613) (dec_true fact656) (dec_false fact657) (dec_false fact658) (dec_true fact618) (dec_true fact620) (dec_false fact622) (dec_false fact624) (dec_false fact626) (dec_false fact628) (dec_false fact630) (dec_false fact632) (dec_false fact634) (dec_false fact636) (dec_false fact638) (dec_false fact640) (dec_false fact642) (dec_false fact659) (dec_false fact645) (dec_false fact647) (dec_false fact649) (dec_false fact651) (dec_true fact660)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow506 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact654, realises506⟩
-- 00001100000010000000001: open-extension(sum(cocountable-reals, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness518 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises518 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  Core.mk_realises 4198448 (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_true fact665) (dec_true fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_true fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow518 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact684, realises518⟩
-- 10001100000010000000001: open-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness519 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises519 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  Core.mk_realises 4198449 (dec_true fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_true fact689) (dec_true fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_true fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow519 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact708, realises519⟩
-- 10000000000111000000001: closed-extension(sum(telophase, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness540 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises540 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  Core.mk_realises 4208641 (dec_true fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_true fact720) (dec_true fact721) (dec_true fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_true fact731)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow540 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact732, realises540⟩
-- 00001000000111000000001: sum(telophase, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness541 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises541 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  Core.mk_realises 4208656 (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_true fact744) (dec_true fact745) (dec_true fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_true fact755)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow541 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact756, realises541⟩
-- 00001000000111100000001: sum(spec-reals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness567 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises567 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  Core.mk_realises 4225040 (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768) (dec_true fact769) (dec_true fact770) (dec_true fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_true fact779)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow567 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact780, realises567⟩
-- 10001000000111100000001: product(cofinite-reals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness568 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared00.fact620, Shared00.fact622, Shared00.fact617, Shared00.fact624, Shared00.fact614, Shared00.fact625, Shared00.fact619, fact781, fact782, fact783, fact784, Shared00.fact612, Shared00.fact610, Shared00.fact618, Shared00.fact611, Shared00.fact608, fact785, Shared00.fact628, fact786, Shared00.fact613, Shared00.fact615, fact787, Shared00.fact607⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises568 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  Core.mk_realises 4225041 (dec_true Shared00.fact620) (dec_false Shared00.fact622) (dec_false Shared00.fact617) (dec_false Shared00.fact624) (dec_true Shared00.fact614) (dec_false Shared00.fact625) (dec_false Shared00.fact619) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_true Shared00.fact612) (dec_true Shared00.fact610) (dec_true Shared00.fact618) (dec_true Shared00.fact611) (dec_false Shared00.fact608) (dec_false fact785) (dec_false Shared00.fact628) (dec_false fact786) (dec_false Shared00.fact613) (dec_false Shared00.fact615) (dec_false fact787) (dec_true Shared00.fact607)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow568 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared00.fact621, realises568⟩
-- 11001000000111100000001: product(cofinite-reals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness569 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared01.fact564, Shared01.fact567, Shared01.fact554, Shared01.fact568, Shared01.fact550, Shared01.fact569, Shared01.fact562, Shared01.fact531, Shared01.fact557, Shared01.fact532, Shared01.fact537, Shared01.fact546, Shared01.fact540, Shared01.fact555, Shared01.fact543, Shared01.fact538, Shared01.fact556, Shared01.fact570, Shared01.fact551, Shared01.fact547, Shared01.fact553, Shared01.fact559, Shared01.fact536⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises569 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  Core.mk_realises 4225043 (dec_true Shared01.fact564) (dec_true Shared01.fact567) (dec_false Shared01.fact554) (dec_false Shared01.fact568) (dec_true Shared01.fact550) (dec_false Shared01.fact569) (dec_false Shared01.fact562) (dec_false Shared01.fact531) (dec_false Shared01.fact557) (dec_false Shared01.fact532) (dec_false Shared01.fact537) (dec_true Shared01.fact546) (dec_true Shared01.fact540) (dec_true Shared01.fact555) (dec_true Shared01.fact543) (dec_false Shared01.fact538) (dec_false Shared01.fact556) (dec_false Shared01.fact570) (dec_false Shared01.fact551) (dec_false Shared01.fact547) (dec_false Shared01.fact553) (dec_false Shared01.fact559) (dec_true Shared01.fact536)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow569 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared01.fact566, realises569⟩
-- 00001100000000010000001: sum(spec-reals, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness583 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises583 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  Core.mk_realises 4227120 (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792) (dec_true fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_true fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow583 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact812, realises583⟩
-- 10001100000000010000001: closed-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness584 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises584 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  Core.mk_realises 4227121 (dec_true fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_true fact817) (dec_true fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow584 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact836, realises584⟩
-- 11001100000000010000001: sum(opc-arens-fort, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness585 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises585 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  Core.mk_realises 4227123 (dec_true fact837) (dec_true fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841) (dec_true fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_true fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_true fact859)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow585 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact860, realises585⟩
-- 11101100000000010000001: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness586 : (TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Countable (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (BaireSpace (TopologyByExample.CocountableTopology ℝ)) := ⟨fact576, fact564, fact568, fact562, fact565, fact569, fact561, fact574, fact577, fact580, fact579, fact584, fact587, fact590, fact592, fact803, fact595, fact598, fact586, fact602, fact606, fact608, fact610⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises586 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  Core.mk_realises 4227127 (dec_true fact576) (dec_true fact564) (dec_true fact568) (dec_false fact562) (dec_true fact565) (dec_true fact569) (dec_false fact561) (dec_false fact574) (dec_false fact577) (dec_false fact580) (dec_false fact579) (dec_false fact584) (dec_false fact587) (dec_false fact590) (dec_false fact592) (dec_true fact803) (dec_false fact595) (dec_false fact598) (dec_false fact586) (dec_false fact602) (dec_false fact606) (dec_false fact608) (dec_true fact610)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow586 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact583, realises586⟩
-- 00001100000010010000001: open-extension(sum(spec-reals, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness600 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises600 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  Core.mk_realises 4231216 (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865) (dec_true fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_true fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow600 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact884, realises600⟩
-- 10001100000010010000001: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness601 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises601 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  Core.mk_realises 4231217 (dec_true fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889) (dec_true fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_true fact897) (dec_false fact898) (dec_false fact899) (dec_true fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_true fact907)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow601 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact908, realises601⟩
-- 10000000000111110000001: closed-extension(sum(either-or, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness648 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises648 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  Core.mk_realises 4257793 (dec_true fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_true fact920) (dec_true fact921) (dec_true fact922) (dec_true fact923) (dec_true fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_true fact931)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow648 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact932, realises648⟩
-- 00001000000111110000001: sum(either-or, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness649 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises649 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  Core.mk_realises 4257808 (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_true fact944) (dec_true fact945) (dec_true fact946) (dec_true fact947) (dec_true fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_true fact955)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow649 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact956, realises649⟩
-- 10001000000111110000001: sum(either-or, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness650 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) := ⟨fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises650 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  Core.mk_realises 4257809 (dec_true fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_true fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_true fact968) (dec_true fact969) (dec_true fact970) (dec_true fact971) (dec_true fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_true fact979)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow650 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)), inferInstance, fact980, realises650⟩
-- 10000000000111111000001: closed-extension(product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness660 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises660 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  Core.mk_realises 4323329 (dec_true fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_true fact992) (dec_true fact993) (dec_true fact994) (dec_true fact995) (dec_true fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_true fact1003)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow660 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1004, realises660⟩
-- 00001000000111111000001: product(cofinite-reals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness661 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) := ⟨Shared03.fact695, Shared03.fact698, Shared03.fact689, Shared03.fact699, Shared03.fact686, Shared03.fact700, Shared03.fact693, Shared03.fact667, Shared03.fact691, Shared03.fact668, Shared03.fact675, Shared03.fact682, Shared03.fact679, Shared03.fact690, Shared03.fact680, Shared03.fact677, Shared03.fact676, Shared03.fact701, Shared03.fact687, Shared03.fact683, Shared03.fact688, Shared03.fact692, Shared03.fact674⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises661 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  Core.mk_realises 4323344 (dec_false Shared03.fact695) (dec_false Shared03.fact698) (dec_false Shared03.fact689) (dec_false Shared03.fact699) (dec_true Shared03.fact686) (dec_false Shared03.fact700) (dec_false Shared03.fact693) (dec_false Shared03.fact667) (dec_false Shared03.fact691) (dec_false Shared03.fact668) (dec_false Shared03.fact675) (dec_true Shared03.fact682) (dec_true Shared03.fact679) (dec_true Shared03.fact690) (dec_true Shared03.fact680) (dec_true Shared03.fact677) (dec_true Shared03.fact676) (dec_false Shared03.fact701) (dec_false Shared03.fact687) (dec_false Shared03.fact683) (dec_false Shared03.fact688) (dec_false Shared03.fact692) (dec_true Shared03.fact674)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow661 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared03.fact696, realises661⟩
-- 10001000000111111000001: open-extension(cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness662 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) := ⟨Shared00.fact369, Shared00.fact372, Shared00.fact362, Shared00.fact373, Shared00.fact357, Shared00.fact374, Shared00.fact368, Shared00.fact334, Shared00.fact366, Shared00.fact341, Shared00.fact344, Shared00.fact352, fact1005, Shared00.fact363, Shared00.fact349, Shared00.fact347, fact1006, Shared00.fact375, Shared00.fact360, Shared00.fact356, Shared00.fact361, Shared00.fact367, Shared00.fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises662 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  Core.mk_realises 4323345 (dec_true Shared00.fact369) (dec_false Shared00.fact372) (dec_false Shared00.fact362) (dec_false Shared00.fact373) (dec_true Shared00.fact357) (dec_false Shared00.fact374) (dec_false Shared00.fact368) (dec_false Shared00.fact334) (dec_false Shared00.fact366) (dec_false Shared00.fact341) (dec_false Shared00.fact344) (dec_true Shared00.fact352) (dec_true fact1005) (dec_true Shared00.fact363) (dec_true Shared00.fact349) (dec_true Shared00.fact347) (dec_true fact1006) (dec_false Shared00.fact375) (dec_false Shared00.fact360) (dec_false Shared00.fact356) (dec_false Shared00.fact361) (dec_false Shared00.fact367) (dec_true Shared00.fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow662 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℝ)), inferInstance, Shared00.fact371, realises662⟩
-- 11001000000111111000001: cofinite-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness663 : (TopologyByExample.TDSpace (CofiniteTopology ℝ)) ∧ (T1Space (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℝ))) ∧ (¬(T2Space (CofiniteTopology ℝ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ)) ∧ (CompactSpace (CofiniteTopology ℝ)) ∧ (LocallyCompactSpace (CofiniteTopology ℝ)) ∧ (PrespectralSpace (CofiniteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℝ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℝ))) ∧ (¬(Finite (CofiniteTopology ℝ))) ∧ (¬(Countable (CofiniteTopology ℝ))) ∧ (¬(FirstCountableTopology (CofiniteTopology ℝ))) ∧ (¬(SecondCountableTopology (CofiniteTopology ℝ))) ∧ (BaireSpace (CofiniteTopology ℝ)) := ⟨Shared03.fact62, Shared03.fact43, Shared03.fact61, Shared03.fact65, Shared03.fact44, Shared03.fact45, Shared03.fact46, Shared03.fact42, Shared03.fact63, Shared03.fact48, Shared03.fact47, Shared03.fact55, Shared03.fact52, Shared03.fact54, Shared03.fact53, Shared03.fact51, Shared03.fact50, Shared03.fact67, Shared03.fact60, Shared03.fact58, Shared03.fact41, Shared03.fact59, Shared03.fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises663 : Core.studyRow (CofiniteTopology ℝ) = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  Core.mk_realises 4323347 (dec_true Shared03.fact62) (dec_true Shared03.fact43) (dec_false Shared03.fact61) (dec_false Shared03.fact65) (dec_true Shared03.fact44) (dec_false Shared03.fact45) (dec_false Shared03.fact46) (dec_false Shared03.fact42) (dec_false Shared03.fact63) (dec_false Shared03.fact48) (dec_false Shared03.fact47) (dec_true Shared03.fact55) (dec_true Shared03.fact52) (dec_true Shared03.fact54) (dec_true Shared03.fact53) (dec_true Shared03.fact51) (dec_true Shared03.fact50) (dec_false Shared03.fact67) (dec_false Shared03.fact60) (dec_false Shared03.fact58) (dec_false Shared03.fact41) (dec_false Shared03.fact59) (dec_true Shared03.fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow663 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℝ), inferInstance, Shared03.fact64, realises663⟩
-- 00000000011101100000101: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness789 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises789 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  Core.mk_realises 5271040 (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_true fact1016) (dec_true fact1017) (dec_true fact1018) (dec_false fact1019) (dec_true fact1020) (dec_true fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1027) (dec_false fact1028) (dec_true fact1029)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow789 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1030, realises789⟩
-- 10000001011101100000101: sum(discrete-reals, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness790 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises790 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  Core.mk_realises 5271169 (dec_true fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_true fact1038) (dec_false fact1039) (dec_true fact1040) (dec_true fact1041) (dec_true fact1042) (dec_false fact1043) (dec_true fact1044) (dec_true fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_true fact1051) (dec_false fact1052) (dec_true fact1053)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow790 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1054, realises790⟩
-- 00000000111101100000101: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness791 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1065, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises791 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  Core.mk_realises 5271296 (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063) (dec_true fact1065) (dec_true fact1067) (dec_true fact1068) (dec_false fact1069) (dec_true fact1070) (dec_true fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_true fact1077) (dec_false fact1078) (dec_true fact1079)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow791 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1080, realises791⟩
-- 10000001111101100000101: sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness793 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1081, Shared01.fact1013, Shared01.fact1001, Shared01.fact1015, Shared01.fact995, Shared01.fact1016, Shared01.fact1010, fact1082, Shared01.fact1005, fact1064, fact1066, Shared01.fact992, Shared01.fact985, Shared01.fact1002, Shared01.fact988, Shared01.fact984, Shared01.fact1003, Shared01.fact1019, Shared01.fact997, Shared01.fact993, Shared01.fact999, Shared01.fact1006, Shared01.fact983⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises793 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  Core.mk_realises 5271425 (dec_true fact1081) (dec_false Shared01.fact1013) (dec_false Shared01.fact1001) (dec_false Shared01.fact1015) (dec_false Shared01.fact995) (dec_false Shared01.fact1016) (dec_false Shared01.fact1010) (dec_true fact1082) (dec_true Shared01.fact1005) (dec_true fact1064) (dec_true fact1066) (dec_true Shared01.fact992) (dec_false Shared01.fact985) (dec_true Shared01.fact1002) (dec_true Shared01.fact988) (dec_false Shared01.fact984) (dec_false Shared01.fact1003) (dec_false Shared01.fact1019) (dec_false Shared01.fact997) (dec_false Shared01.fact993) (dec_true Shared01.fact999) (dec_false Shared01.fact1006) (dec_true Shared01.fact983)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow793 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, Shared01.fact1011, realises793⟩
-- 10001111111101100000101: product(poset-two-zeros, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness794 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) := ⟨Shared01.fact732, Shared01.fact739, Shared01.fact717, Shared01.fact741, Shared01.fact711, Shared01.fact742, Shared01.fact727, Shared01.fact677, Shared01.fact721, Shared01.fact680, Shared01.fact693, Shared01.fact705, Shared01.fact698, Shared01.fact718, Shared01.fact701, Shared01.fact695, Shared01.fact720, Shared01.fact746, Shared01.fact712, Shared01.fact707, Shared01.fact715, Shared01.fact724, Shared01.fact690⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises794 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  Core.mk_realises 5271537 (dec_true Shared01.fact732) (dec_false Shared01.fact739) (dec_false Shared01.fact717) (dec_false Shared01.fact741) (dec_true Shared01.fact711) (dec_true Shared01.fact742) (dec_true Shared01.fact727) (dec_true Shared01.fact677) (dec_true Shared01.fact721) (dec_true Shared01.fact680) (dec_true Shared01.fact693) (dec_true Shared01.fact705) (dec_false Shared01.fact698) (dec_true Shared01.fact718) (dec_true Shared01.fact701) (dec_false Shared01.fact695) (dec_false Shared01.fact720) (dec_false Shared01.fact746) (dec_false Shared01.fact712) (dec_false Shared01.fact707) (dec_true Shared01.fact715) (dec_false Shared01.fact724) (dec_true Shared01.fact690)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow794 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)), inferInstance, Shared01.fact733, realises794⟩
-- 00000000001101010000101: closed-extension(sum(real-scott, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness834 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises834 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5286912 : Nat).testBit i.val) :=
  Core.mk_realises 5286912 (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_true fact1093) (dec_true fact1094) (dec_false fact1095) (dec_true fact1096) (dec_false fact1097) (dec_true fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103) (dec_false fact1104) (dec_true fact1105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow834 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1106, realises834⟩
-- 00000000011101110000101: sum(discrete-reals, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness857 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises857 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  Core.mk_realises 5303808 (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_true fact1116) (dec_true fact1117) (dec_true fact1118) (dec_false fact1119) (dec_true fact1120) (dec_true fact1121) (dec_true fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127) (dec_false fact1128) (dec_true fact1129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow857 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1130, realises857⟩
-- 10000001011101110000101: sum(discrete-reals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness858 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises858 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  Core.mk_realises 5303937 (dec_true fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_true fact1138) (dec_false fact1139) (dec_true fact1140) (dec_true fact1141) (dec_true fact1142) (dec_false fact1143) (dec_true fact1144) (dec_true fact1145) (dec_true fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_true fact1151) (dec_false fact1152) (dec_true fact1153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow858 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1154, realises858⟩
-- 00000000111101110000101: sum(nat-top-scott, sum(discrete-reals, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness859 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1165, fact1167, fact1168, fact1169, fact1170, fact1172, fact1174, fact1175, fact1176, fact1177, fact1178, fact1180, fact1181, fact1182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises859 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  Core.mk_realises 5304064 (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163) (dec_true fact1165) (dec_true fact1167) (dec_true fact1168) (dec_false fact1169) (dec_true fact1170) (dec_true fact1172) (dec_true fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_true fact1180) (dec_false fact1181) (dec_true fact1182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow859 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1183, realises859⟩
-- 00001110111101110000101: sum(nat-top-scott, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness860 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) := ⟨fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises860 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  Core.mk_realises 5304176 (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_true fact1188) (dec_true fact1189) (dec_true fact1190) (dec_false fact1191) (dec_true fact1192) (dec_true fact1193) (dec_true fact1194) (dec_true fact1195) (dec_false fact1196) (dec_true fact1197) (dec_true fact1198) (dec_true fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_true fact1204) (dec_false fact1205) (dec_true fact1206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow860 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact1207, realises860⟩
-- 10000001111101110000101: sum(discrete-reals, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness861 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1208, Shared03.fact941, Shared03.fact916, Shared03.fact943, Shared03.fact911, Shared03.fact944, Shared03.fact937, fact1209, Shared03.fact930, fact1164, fact1166, Shared03.fact907, Shared03.fact898, Shared03.fact917, fact1171, fact1173, Shared03.fact919, Shared03.fact947, Shared03.fact912, Shared03.fact909, fact1179, Shared03.fact933, Shared03.fact895⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises861 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  Core.mk_realises 5304193 (dec_true fact1208) (dec_false Shared03.fact941) (dec_false Shared03.fact916) (dec_false Shared03.fact943) (dec_false Shared03.fact911) (dec_false Shared03.fact944) (dec_false Shared03.fact937) (dec_true fact1209) (dec_true Shared03.fact930) (dec_true fact1164) (dec_true fact1166) (dec_true Shared03.fact907) (dec_false Shared03.fact898) (dec_true Shared03.fact917) (dec_true fact1171) (dec_true fact1173) (dec_false Shared03.fact919) (dec_false Shared03.fact947) (dec_false Shared03.fact912) (dec_false Shared03.fact909) (dec_true fact1179) (dec_false Shared03.fact933) (dec_true Shared03.fact895)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow861 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared03.fact939, realises861⟩
-- 11111111111101110100101: discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness886 : (TopologyByExample.TDSpace (WithDiscreteTopology ℝ)) ∧ (T1Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (WithDiscreteTopology ℝ)) ∧ (T2Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (WithDiscreteTopology ℝ)) ∧ (AlexandrovDiscrete (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.BSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ)) ∧ (¬(CompactSpace (WithDiscreteTopology ℝ))) ∧ (LocallyCompactSpace (WithDiscreteTopology ℝ)) ∧ (PrespectralSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (WithDiscreteTopology ℝ)) ∧ (¬(Finite (WithDiscreteTopology ℝ))) ∧ (¬(Countable (WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (WithDiscreteTopology ℝ))) ∧ (BaireSpace (WithDiscreteTopology ℝ)) := ⟨Shared02.fact73, Shared03.fact926, Shared03.fact964, Shared03.fact925, Shared03.fact927, Shared02.fact74, Shared02.fact71, Shared03.fact922, Shared03.fact928, Shared03.fact923, Shared03.fact924, Shared03.fact903, Shared03.fact897, Shared03.fact902, Shared02.fact58, Shared03.fact965, Shared03.fact918, Shared03.fact921, Shared03.fact896, Shared03.fact908, Shared02.fact66, Shared03.fact932, Shared03.fact893⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises886 : Core.studyRow (WithDiscreteTopology ℝ) = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  Core.mk_realises 5435391 (dec_true Shared02.fact73) (dec_true Shared03.fact926) (dec_true Shared03.fact964) (dec_true Shared03.fact925) (dec_true Shared03.fact927) (dec_true Shared02.fact74) (dec_true Shared02.fact71) (dec_true Shared03.fact922) (dec_true Shared03.fact928) (dec_true Shared03.fact923) (dec_true Shared03.fact924) (dec_true Shared03.fact903) (dec_false Shared03.fact897) (dec_true Shared03.fact902) (dec_true Shared02.fact58) (dec_true Shared03.fact965) (dec_false Shared03.fact918) (dec_true Shared03.fact921) (dec_false Shared03.fact896) (dec_false Shared03.fact908) (dec_true Shared02.fact66) (dec_false Shared03.fact932) (dec_true Shared03.fact893)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow886 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  ⟨(WithDiscreteTopology ℝ), inferInstance, Shared03.fact938, realises886⟩
-- 11001110000101100000111: product(discrete-naturals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness933 : (TopologyByExample.TDSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact427, fact429, fact1210, fact1211, fact433, fact1213, fact1212, fact1214, fact1215, fact1216, fact1217, fact441, fact443, fact445, fact447, fact449, fact451, fact1218, fact1219, fact455, fact457, fact459, fact1220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises933 : Core.studyRow ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  Core.mk_realises 7366771 (dec_true fact427) (dec_true fact429) (dec_false fact1210) (dec_false fact1211) (dec_true fact433) (dec_true fact1213) (dec_true fact1212) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_true fact441) (dec_false fact443) (dec_true fact445) (dec_true fact447) (dec_false fact449) (dec_false fact451) (dec_false fact1218) (dec_false fact1219) (dec_false fact455) (dec_true fact457) (dec_true fact459) (dec_true fact1220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow933 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact462, realises933⟩
-- 10001000000101100001111: closed-extension(sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1031 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1031 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  Core.mk_realises 7890961 (dec_true fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_true fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_true fact1234) (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_true fact1240) (dec_true fact1241) (dec_true fact1242) (dec_true fact1243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1031 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))), inferInstance, fact1244, realises1031⟩
-- 11001110000101100001111: sum(discrete-naturals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1034 : (TopologyByExample.TDSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact464, fact466, fact1245, fact1246, fact470, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact478, fact480, fact482, fact484, fact486, fact488, fact1254, fact1255, fact492, fact494, fact496, fact1256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1034 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  Core.mk_realises 7891059 (dec_true fact464) (dec_true fact466) (dec_false fact1245) (dec_false fact1246) (dec_true fact470) (dec_true fact1248) (dec_true fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact478) (dec_false fact480) (dec_true fact482) (dec_true fact484) (dec_false fact486) (dec_false fact488) (dec_false fact1254) (dec_false fact1255) (dec_true fact492) (dec_true fact494) (dec_true fact496) (dec_true fact1256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1034 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact499, realises1034⟩
-- 10001110000101110001111: sum(khalimsky-line, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1076 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) := ⟨fact1257, fact1258, fact1259, fact1260, fact1261, fact1263, fact1265, fact1268, fact1270, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1076 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))) = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  Core.mk_realises 7923825 (dec_true fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_true fact1261) (dec_true fact1263) (dec_true fact1265) (dec_false fact1268) (dec_false fact1270) (dec_false fact1273) (dec_false fact1274) (dec_true fact1275) (dec_false fact1276) (dec_true fact1277) (dec_true fact1278) (dec_true fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_true fact1283) (dec_true fact1284) (dec_true fact1285) (dec_true fact1287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1076 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))), inferInstance, fact1288, realises1076⟩
-- 10001110000111110001111: open-extension(one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1090 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) := ⟨fact1289, fact1299, fact1307, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1308, fact1322, fact1300, fact1323, fact1324, fact1306, fact1297, fact1309, fact1325, fact1326, fact1327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1090 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint (ℕ))) = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  Core.mk_realises 7927921 (dec_true fact1289) (dec_false fact1299) (dec_false fact1307) (dec_false fact1313) (dec_true fact1314) (dec_true fact1315) (dec_true fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1321) (dec_true fact1308) (dec_true fact1322) (dec_true fact1300) (dec_true fact1323) (dec_false fact1324) (dec_false fact1306) (dec_false fact1297) (dec_true fact1309) (dec_true fact1325) (dec_true fact1326) (dec_true fact1327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1090 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint (ℕ))), inferInstance, fact1328, realises1090⟩
-- 00001000000111111001111: closed-extension(product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1101 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1101 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  Core.mk_realises 7993360 (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_true fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_true fact1341) (dec_true fact1342) (dec_true fact1343) (dec_true fact1344) (dec_true fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_true fact1349) (dec_true fact1350) (dec_true fact1351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1352, realises1101⟩
-- 10001000000111111001111: closed-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1102 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) := ⟨fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1102 : Core.studyRow (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)) = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  Core.mk_realises 7993361 (dec_true fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_true fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_true fact1364) (dec_true fact1365) (dec_true fact1366) (dec_true fact1367) (dec_true fact1368) (dec_true fact1369) (dec_false fact1370) (dec_false fact1371) (dec_true fact1372) (dec_true fact1373) (dec_true fact1374) (dec_true fact1375)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (CofiniteTopology ℕ)), inferInstance, fact1376, realises1102⟩
-- 11111110000101110101111: sum(discrete-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1112 : (TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T2Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(Finite ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((ℕ) ⊕ (OnePoint (ℕ)))) := ⟨fact1377, fact1378, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1112 : Core.studyRow ((ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  Core.mk_realises 8054911 (dec_true fact1377) (dec_true fact1378) (dec_true fact1380) (dec_true fact1381) (dec_true fact1382) (dec_true fact1383) (dec_true fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_true fact1389) (dec_false fact1390) (dec_true fact1391) (dec_true fact1392) (dec_true fact1393) (dec_false fact1394) (dec_true fact1395) (dec_false fact1396) (dec_true fact1397) (dec_true fact1398) (dec_true fact1399) (dec_true fact1400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact1401, realises1112⟩
-- 11111111111101110101111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1113 : (TopologyByExample.TDSpace ℕ) ∧ (T1Space ℕ) ∧ (TopologyByExample.KCSpace ℕ) ∧ (T2Space ℕ) ∧ (TopologyByExample.DSpace ℕ) ∧ (TopologyByExample.WellFilteredSpace ℕ) ∧ (TopologyByExample.SoberSpace ℕ) ∧ (AlexandrovDiscrete ℕ) ∧ (TopologyByExample.ScottTopologySpace ℕ) ∧ (TopologyByExample.BSpace ℕ) ∧ (TopologyByExample.CSpace ℕ) ∧ (TopologyByExample.CoreCompactSpace ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (PrespectralSpace ℕ) ∧ (TopologyByExample.CoherentSpace ℕ) ∧ (¬(TopologicalSpace.NoetherianSpace ℕ)) ∧ (ZeroDimensionalSpace ℕ) ∧ (¬(Finite ℕ)) ∧ (Countable ℕ) ∧ (FirstCountableTopology ℕ) ∧ (SecondCountableTopology ℕ) ∧ (BaireSpace ℕ) := ⟨Shared01.fact115, Shared01.fact108, fact137, Shared01.fact107, Shared01.fact109, fact1247, Shared01.fact113, Shared01.fact97, fact1404, fact1402, fact1403, Shared01.fact105, Shared01.fact101, Shared01.fact103, Shared01.fact104, fact138, fact112, Shared01.fact96, Shared01.fact100, fact116, Shared01.fact111, Shared01.fact110, Shared01.fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1113 : Core.studyRow (ℕ) = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  Core.mk_realises 8056831 (dec_true Shared01.fact115) (dec_true Shared01.fact108) (dec_true fact137) (dec_true Shared01.fact107) (dec_true Shared01.fact109) (dec_true fact1247) (dec_true Shared01.fact113) (dec_true Shared01.fact97) (dec_true fact1404) (dec_true fact1402) (dec_true fact1403) (dec_true Shared01.fact105) (dec_false Shared01.fact101) (dec_true Shared01.fact103) (dec_true Shared01.fact104) (dec_true fact138) (dec_false fact112) (dec_true Shared01.fact96) (dec_false Shared01.fact100) (dec_true fact116) (dec_true Shared01.fact111) (dec_true Shared01.fact110) (dec_true Shared01.fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared01.fact114, realises1113⟩
-- 11111110000111110101111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1114 : (TopologyByExample.TDSpace (OnePoint (ℕ))) ∧ (T1Space (OnePoint (ℕ))) ∧ (TopologyByExample.KCSpace (OnePoint (ℕ))) ∧ (T2Space (OnePoint (ℕ))) ∧ (TopologyByExample.DSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (ℕ))) ∧ (TopologyByExample.SoberSpace (OnePoint (ℕ))) ∧ (¬(AlexandrovDiscrete (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint (ℕ))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (PrespectralSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CoherentSpace (OnePoint (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (SecondCountableTopology (OnePoint (ℕ))) ∧ (BaireSpace (OnePoint (ℕ))) := ⟨fact149, fact148, fact1379, fact1301, fact154, fact1262, fact1264, fact1267, fact1269, fact1272, fact1271, fact167, fact164, fact166, fact172, fact174, fact176, fact171, fact1296, fact180, fact549, fact552, fact1286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1114 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  Core.mk_realises 8059007 (dec_true fact149) (dec_true fact148) (dec_true fact1379) (dec_true fact1301) (dec_true fact154) (dec_true fact1262) (dec_true fact1264) (dec_false fact1267) (dec_false fact1269) (dec_false fact1272) (dec_false fact1271) (dec_true fact167) (dec_true fact164) (dec_true fact166) (dec_true fact172) (dec_true fact174) (dec_false fact176) (dec_true fact171) (dec_false fact1296) (dec_true fact180) (dec_true fact549) (dec_true fact552) (dec_true fact1286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, fact185, realises1114⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
